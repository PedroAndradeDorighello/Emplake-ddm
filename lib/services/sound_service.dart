import 'dart:math' as math;
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _rate = 22050;

/// Efeitos sonoros e música de fundo. Tudo começa em silêncio.
///
/// Os efeitos são sintetizados aqui (sem arquivos); a música é
/// assets/sounds/music_chalk.wav, gerada por tool/gen_music.py.
class SoundService {
  SoundService() {
    for (final p in _pool) {
      p.setPlayerMode(PlayerMode.lowLatency);
    }
    _music.setReleaseMode(ReleaseMode.loop);
  }

  /// Vários players em rodízio: um clique não corta o som de acerto.
  final List<AudioPlayer> _pool = List.generate(4, (_) => AudioPlayer());
  int _next = 0;
  final AudioPlayer _music = AudioPlayer();

  bool enabled = false;
  double volume = 0;
  bool musicEnabled = false;
  double musicVolume = 0;
  bool _musicStarted = false;
  bool _musicBlocked = false;

  Future<void> apply({required bool enabled, required double volume}) async {
    this.volume = volume.clamp(0.0, 1.0);
    this.enabled = enabled && this.volume > 0.001;
  }

  /// Liga/desliga a música. No navegador ela só pode começar depois de um
  /// toque do usuário; se for bloqueada, tenta de novo em [resumeMusicIfPending].
  Future<void> applyMusic({required bool enabled, required double volume}) async {
    musicVolume = volume.clamp(0.0, 1.0);
    musicEnabled = enabled && musicVolume > 0.001;
    try {
      if (!musicEnabled) {
        if (_musicStarted) await _music.pause();
        return;
      }
      // Música fica mais baixa que os efeitos para não competir com eles.
      await _music.setVolume(musicVolume * 0.6);
      if (_musicStarted) {
        await _music.resume();
      } else {
        await _music.play(AssetSource('sounds/music_chalk.wav'), volume: musicVolume * 0.6);
        _musicStarted = true;
      }
      _musicBlocked = false;
    } catch (_) {
      _musicBlocked = true;
    }
  }

  Future<void> resumeMusicIfPending() async {
    if (!_musicBlocked || !musicEnabled) return;
    await applyMusic(enabled: true, volume: musicVolume);
  }

  final Map<String, Uint8List> _cache = {};

  /// Toque leve em botões, abas e opções.
  Future<void> playClick() => _play('click', () => _mix([
        _noiseBurst(ms: 14, gain: 0.25, seed: 1),
        _tone(freq: 1450, ms: 28, gain: 0.22, attack: 10, release: 300),
      ]));

  /// Escolher um espaço do tabuleiro.
  Future<void> playSelect() => _play('select', () => _tone(freq: 880, ms: 55, gain: 0.35, release: 600));

  /// Sinal colocado: batidinha de giz na lousa.
  Future<void> playPlace() => _play('place', () => _mix([
        _noiseBurst(ms: 30, gain: 0.35, seed: 2),
        _tone(freq: 420, ms: 85, gain: 0.55, release: 900),
      ]));

  /// Sinal retirado: nota que desce.
  Future<void> playRemove() => _play('remove', () => _glide(from: 460, to: 250, ms: 110, gain: 0.45));

  Future<void> playUndo() => _play('undo', () => _notes([523, 392], noteMs: 70, gain: 0.4));

  /// Dica: brilhinho subindo.
  Future<void> playHint() => _play('hint', () => _notes([1047, 1319, 1568, 2093], noteMs: 70, gain: 0.3, bell: true));

  /// Pular: "vush" de papel virando.
  Future<void> playSkip() => _play('skip', () => _whoosh(ms: 260, gain: 0.35));

  /// Limpar: apagador passando na lousa.
  Future<void> playClear() => _play('clear', () => _eraser(ms: 320, gain: 0.3));

  /// Próximo número.
  Future<void> playNext() => _play('next', () => _notes([659, 880], noteMs: 90, gain: 0.35, bell: true));

  /// Acerto: arpejo de dó maior com brilho no fim.
  Future<void> playSuccess() => _play('success', () => _notes([523, 659, 784, 1047], noteMs: 120, gain: 0.45, bell: true, tail: 600));

  /// Erro: duas notas descendo, sem ser agressivo.
  Future<void> playFail() => _play('fail', () => _notes([330, 247], noteMs: 140, gain: 0.4, square: true));

  Future<void> _play(String key, Uint8List Function() build) async {
    if (!enabled || volume <= 0.001) return;
    final wav = _cache[key] ??= build();
    final player = _pool[_next];
    _next = (_next + 1) % _pool.length;
    try {
      await player.stop();
      await player.setVolume(volume);
      // Não espera o áudio terminar — só dispara.
      player.play(BytesSource(wav, mimeType: 'audio/wav'));
    } catch (_) {}
  }

  Future<void> dispose() async {
    for (final p in _pool) {
      await p.dispose();
    }
    await _music.dispose();
  }
}

final soundServiceProvider = Provider<SoundService>((ref) {
  final s = SoundService();
  ref.onDispose(s.dispose);
  return s;
});

// ---------------------------------------------------------------------------
// Síntese simples em PCM 16 bits mono.

List<double> _render(int ms, double Function(double t, int i, int n) sampleAt) {
  final n = _rate * ms ~/ 1000;
  return [for (var i = 0; i < n; i++) sampleAt(i / _rate, i, n)];
}

double _envelope(int i, int n, {int attack = 60, int release = 400}) {
  final a = i < attack ? i / attack : 1.0;
  final r = i > n - release ? (n - i) / release : 1.0;
  return (a * r).clamp(0.0, 1.0);
}

Uint8List _tone({required double freq, required int ms, double gain = 0.5, int attack = 60, int release = 400}) =>
    _pcmToWav(_toneSamples(freq: freq, ms: ms, gain: gain, attack: attack, release: release));

List<double> _toneSamples({
  required double freq,
  required int ms,
  double gain = 0.5,
  int attack = 60,
  int release = 400,
  bool bell = false,
  bool square = false,
}) {
  return _render(ms, (t, i, n) {
    final env = _envelope(i, n, attack: attack, release: release);
    var s = math.sin(2 * math.pi * freq * t);
    if (bell) {
      // Sino/marimba: harmônico agudo que some rápido.
      s += 0.35 * math.sin(2 * math.pi * freq * 2.76 * t) * math.exp(-t * 18);
      s *= math.exp(-t * 4);
    }
    if (square) {
      s = (s + 0.3 * math.sin(2 * math.pi * freq * 3 * t)) * 0.8;
    }
    return s * env * gain;
  });
}

Uint8List _notes(List<double> freqs,
    {required int noteMs, double gain = 0.4, bool bell = false, bool square = false, int tail = 0}) {
  final out = <double>[];
  for (var k = 0; k < freqs.length; k++) {
    final last = k == freqs.length - 1;
    out.addAll(_toneSamples(
      freq: freqs[k],
      ms: noteMs + (last ? tail : 0),
      gain: gain,
      release: last ? 1500 : 300,
      bell: bell,
      square: square,
    ));
  }
  return _pcmToWav(out);
}

Uint8List _glide({required double from, required double to, required int ms, double gain = 0.5}) {
  var phase = 0.0;
  return _pcmToWav(_render(ms, (t, i, n) {
    final f = from + (to - from) * (i / n);
    phase += 2 * math.pi * f / _rate;
    return math.sin(phase) * _envelope(i, n, attack: 40, release: 600) * gain;
  }));
}

List<double> _noiseBurst({required int ms, double gain = 0.3, int seed = 0}) {
  final rnd = math.Random(seed);
  var prev = 0.0;
  return _render(ms, (t, i, n) {
    final x = rnd.nextDouble() * 2 - 1;
    final hp = x - prev; // só o "estalo" agudo
    prev = x;
    return hp * math.exp(-t * 180) * gain;
  });
}

Uint8List _whoosh({required int ms, double gain = 0.3}) {
  final rnd = math.Random(3);
  var lp = 0.0;
  return _pcmToWav(_render(ms, (t, i, n) {
    final p = i / n;
    // Filtro que abre e fecha: o ruído "passa" de um lado para o outro.
    final cutoff = 0.05 + 0.5 * math.sin(math.pi * p);
    lp += cutoff * ((rnd.nextDouble() * 2 - 1) - lp);
    return lp * math.sin(math.pi * p) * gain * 1.6;
  }));
}

Uint8List _eraser({required int ms, double gain = 0.3}) {
  final rnd = math.Random(4);
  var lp = 0.0;
  return _pcmToWav(_render(ms, (t, i, n) {
    lp += 0.25 * ((rnd.nextDouble() * 2 - 1) - lp);
    // Três "passadas" do apagador.
    final strokes = 0.6 + 0.4 * math.sin(2 * math.pi * 3 * t / (ms / 1000));
    return lp * strokes * _envelope(i, n, attack: 300, release: 1500) * gain * 1.8;
  }));
}

Uint8List _mix(List<Object> parts) {
  final lists = [for (final p in parts) p is Uint8List ? _wavToSamples(p) : p as List<double>];
  final len = lists.map((l) => l.length).reduce(math.max);
  return _pcmToWav([
    for (var i = 0; i < len; i++) lists.fold(0.0, (sum, l) => sum + (i < l.length ? l[i] : 0)),
  ]);
}

List<double> _wavToSamples(Uint8List wav) {
  final data = ByteData.sublistView(wav, 44);
  return [for (var i = 0; i + 1 < data.lengthInBytes; i += 2) data.getInt16(i, Endian.little) / 30000];
}

Uint8List _pcmToWav(List<double> samples) {
  final pcm = BytesBuilder(copy: false);
  for (final s in samples) {
    final sample = (s.clamp(-1.0, 1.0) * 30000).round();
    pcm.addByte(sample & 0xff);
    pcm.addByte((sample >> 8) & 0xff);
  }
  final data = pcm.toBytes();
  final header = BytesBuilder(copy: false);
  void u16(int v) {
    header.addByte(v & 0xff);
    header.addByte((v >> 8) & 0xff);
  }

  void u32(int v) {
    header.addByte(v & 0xff);
    header.addByte((v >> 8) & 0xff);
    header.addByte((v >> 16) & 0xff);
    header.addByte((v >> 24) & 0xff);
  }

  header.add('RIFF'.codeUnits);
  u32(36 + data.length);
  header.add('WAVE'.codeUnits);
  header.add('fmt '.codeUnits);
  u32(16);
  u16(1);
  u16(1);
  u32(_rate);
  u32(_rate * 2);
  u16(2);
  u16(16);
  header.add('data'.codeUnits);
  u32(data.length);
  return Uint8List.fromList([...header.toBytes(), ...data]);
}
