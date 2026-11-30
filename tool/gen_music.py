"""Gera a música de fundo do Emplake: assets/sounds/music_chalk.wav.

Composição original e sintetizada aqui mesmo (sem samples de terceiros):
lo-fi calmo em dó maior, 90 BPM, 16 compassos em loop sem emenda.
Vozes: piano elétrico (acordes), baixo, melodia de marimba (pentatônica),
chimbal suave e um bumbo bem leve.

Uso:  python -I tool/gen_music.py
"""
import array
import math
import random
import wave

RATE = 16000          # suficiente para uma trilha suave e mantém o arquivo leve
BPM = 90
BEAT = 60 / BPM
BARS = 16
LENGTH = int(round(BARS * 4 * BEAT * RATE))

buf = [0.0] * LENGTH  # buffer circular: caudas que passam do fim voltam ao início


def midi(n):
    return 440.0 * 2 ** ((n - 69) / 12)


def add(start_s, samples):
    start = int(start_s * RATE)
    for i, v in enumerate(samples):
        buf[(start + i) % LENGTH] += v


def epiano(freq, dur, vel):
    """Piano elétrico: seno + harmônicos com decaimento e leve tremolo."""
    n = int((dur + 1.2) * RATE)
    out = []
    for i in range(n):
        t = i / RATE
        attack = min(1.0, t / 0.012)
        decay = math.exp(-t * 1.6)
        release = 1.0 if t < dur else math.exp(-(t - dur) * 6)
        trem = 1 + 0.06 * math.sin(2 * math.pi * 4.5 * t)
        s = (math.sin(2 * math.pi * freq * t)
             + 0.30 * math.sin(2 * math.pi * freq * 2 * t) * math.exp(-t * 3)
             + 0.08 * math.sin(2 * math.pi * freq * 3 * t) * math.exp(-t * 6))
        out.append(s * attack * decay * release * trem * vel)
    return out


def bass(freq, dur, vel):
    n = int((dur + 0.15) * RATE)
    out = []
    for i in range(n):
        t = i / RATE
        attack = min(1.0, t / 0.01)
        release = 1.0 if t < dur else math.exp(-(t - dur) * 20)
        body = math.exp(-t * 2.2)
        s = (math.sin(2 * math.pi * freq * t)
             + 0.25 * math.sin(2 * math.pi * freq * 2 * t)
             + 0.10 * math.sin(2 * math.pi * freq * 3 * t))
        out.append(s * attack * release * body * vel)
    return out


def marimba(freq, vel):
    n = int(0.9 * RATE)
    out = []
    for i in range(n):
        t = i / RATE
        attack = min(1.0, t / 0.004)
        s = (math.sin(2 * math.pi * freq * t) * math.exp(-t * 5)
             + 0.35 * math.sin(2 * math.pi * freq * 3.98 * t) * math.exp(-t * 14))
        out.append(s * attack * vel)
    return out


rng = random.Random(7)


def hat(vel):
    n = int(0.05 * RATE)
    out, prev = [], 0.0
    for i in range(n):
        x = rng.uniform(-1, 1)
        hp = x - prev  # passa-alta simples: só o "chiado"
        prev = x
        out.append(hp * math.exp(-i / RATE * 90) * vel)
    return out


def kick(vel):
    n = int(0.22 * RATE)
    out, phase = [], 0.0
    for i in range(n):
        t = i / RATE
        f = 48 + 70 * math.exp(-t * 30)
        phase += 2 * math.pi * f / RATE
        out.append(math.sin(phase) * math.exp(-t * 14) * vel)
    return out


# Acordes (notas MIDI) — um por compasso.
C, Am, F, G = [60, 64, 67, 71], [57, 60, 64, 67], [53, 57, 60, 64], [55, 59, 62, 64]
Dm, Em = [50, 53, 57, 60], [52, 55, 59, 62]
PROG = [C, Am, F, G, C, Am, Dm, G,
        F, G, Em, Am, F, G, C, C]
ROOTS = [36, 33, 41, 43, 36, 33, 38, 43,
         41, 43, 40, 45, 41, 43, 36, 36]

PENTA = [72, 74, 76, 79, 81, 84]  # dó pentatônica (oitava 5)

for bar, (chord, root) in enumerate(zip(PROG, ROOTS)):
    t0 = bar * 4 * BEAT
    # Piano elétrico: acorde no 1 e no "e" do 2, levemente "dedilhado".
    for hit, vel in ((0.0, 0.13), (1.5, 0.09)):
        for k, note in enumerate(chord):
            add(t0 + hit * BEAT + k * 0.012, epiano(midi(note), BEAT * 1.4, vel))
    # Baixo: tônica no 1 e no 3, nota de passagem no "e" do 4.
    add(t0, bass(midi(root), BEAT * 0.9, 0.30))
    add(t0 + 2 * BEAT, bass(midi(root), BEAT * 0.9, 0.26))
    nxt = ROOTS[(bar + 1) % BARS]
    add(t0 + 3.5 * BEAT, bass(midi(root + (2 if nxt > root else -1)), BEAT * 0.4, 0.18))
    # Percussão discreta.
    add(t0, kick(0.30))
    add(t0 + 2 * BEAT, kick(0.22))
    for e in range(8):
        add(t0 + e * BEAT / 2, hat(0.05 if e % 2 else 0.08))
    # Melodia: pentatônica em colcheias, mais esparsa na primeira metade.
    density = 0.32 if bar < 8 else 0.45
    last = rng.choice(PENTA)
    for e in range(8):
        strong = e in (0, 4)
        if rng.random() < (density + (0.25 if strong else 0)):
            if strong:
                # Tempo forte: nota do acorde, oitava de cima.
                opts = [n + 12 for n in chord if n + 12 in PENTA] or PENTA
                note = rng.choice(opts)
            else:
                idx = PENTA.index(last) + rng.choice((-1, 1, 1, -2, 2))
                note = PENTA[max(0, min(len(PENTA) - 1, idx))]
            last = note
            add(t0 + e * BEAT / 2, marimba(midi(note), 0.11))

# Eco suave (3/4 de tempo), duas passadas no buffer circular.
delay = int(0.75 * BEAT * RATE)
for _ in range(2):
    src = buf[:]
    for i in range(LENGTH):
        buf[i] += 0.22 * src[(i - delay) % LENGTH]

peak = max(abs(v) for v in buf)
gain = 0.8 / peak
pcm = array.array('h', (int(math.tanh(v * gain) * 30000) for v in buf))
with wave.open('assets/sounds/music_chalk.wav', 'wb') as w:
    w.setnchannels(1)
    w.setsampwidth(2)
    w.setframerate(RATE)
    w.writeframes(pcm.tobytes())
rms = math.sqrt(sum((v * gain) ** 2 for v in buf) / LENGTH)
print(f'{LENGTH / RATE:.1f}s, peak {peak:.2f} -> 0.8, rms {rms:.3f}, {len(pcm) * 2 / 1e6:.2f} MB')
