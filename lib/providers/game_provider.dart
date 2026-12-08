import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/difficulty.dart';
import '../models/game_mode.dart';
import '../models/number_level.dart';
import '../models/puzzle_state.dart';
import '../models/user_progress.dart';
import '../services/complexity.dart';
import '../services/daily_service.dart';
import '../services/expression_evaluator.dart';
import '../services/progress_repository.dart';
import '../services/puzzle_generator.dart';
import '../services/solvable_by_difficulty.dart';
import '../services/solver.dart';
import '../services/sound_service.dart';
import 'auth_provider.dart';
import 'settings_provider.dart';

enum VerifyFeedback {
  none,
  correct,
  incorrect,
  invalid,
  missingEquals,
  nonIntegerDivision,
  divByZero,
  negativeRoot,
  badFactorial,
  unbalanced,
  missingNumber,
}

/// Quantas dicas existem por número: onde fica o =, mais um sinal, tudo.
const kMaxHints = 3;

/// Resultado de escolher um número no modo "Número escolhido".
enum ChosenResult { ok, outOfRange, unsolvable }

/// Estado do modo de jogo atual (sobrevive à troca de número).
class ModeInfo {
  const ModeInfo({
    this.mode = GameMode.classic,
    this.timeLeft = kTimeAttackSeconds,
    this.runSolved = 0,
    this.bestRun = 0,
    this.timeUp = false,
    this.streak = 0,
    this.bestStreak = 0,
    this.dailyDay,
    this.dailyElapsed = 0,
    this.dailyResult,
    this.wantsPick = false,
  });

  final GameMode mode;

  /// Contra o relógio.
  final int timeLeft;
  final int runSolved;
  final int bestRun;
  final bool timeUp;

  /// Sequência.
  final int streak;
  final int bestStreak;

  /// Desafio diário: dia, tempo decorrido e resultado (segundos) se já terminou.
  final String? dailyDay;
  final int dailyElapsed;
  final int? dailyResult;

  /// Número escolhido: a tela deve pedir um número.
  final bool wantsPick;

  bool get dailyDone => mode == GameMode.daily && dailyResult != null;

  ModeInfo copyWith({
    int? timeLeft,
    int? runSolved,
    int? bestRun,
    bool? timeUp,
    int? streak,
    int? bestStreak,
    int? dailyElapsed,
    int? dailyResult,
    bool? wantsPick,
  }) {
    return ModeInfo(
      mode: mode,
      timeLeft: timeLeft ?? this.timeLeft,
      runSolved: runSolved ?? this.runSolved,
      bestRun: bestRun ?? this.bestRun,
      timeUp: timeUp ?? this.timeUp,
      streak: streak ?? this.streak,
      bestStreak: bestStreak ?? this.bestStreak,
      dailyDay: dailyDay,
      dailyElapsed: dailyElapsed ?? this.dailyElapsed,
      dailyResult: dailyResult ?? this.dailyResult,
      wantsPick: wantsPick ?? this.wantsPick,
    );
  }
}

class GameViewState {
  GameViewState({
    required this.puzzle,
    required this.progress,
    this.mode = const ModeInfo(),
    this.numberLevel = NumberLevel.any,
    this.feedback = VerifyFeedback.none,
    this.resetAnim = 0,
    this.loading = false,
    this.canUndo = false,
    this.hintLevel = 0,
    this.hintSolution,
    this.hintMissing = false,
    this.leftValue,
    this.rightValue,
    this.failCount = 0,
    this.lastPoints = 0,
    this.lastMultiplier = 1,
    this.alreadySolved = false,
    this.bestAwarded = 0,
    this.lastComplexity,
  });

  final PuzzleState puzzle;
  final UserProgress progress;
  final ModeInfo mode;

  /// Filtro de dificuldade do número (independente das ferramentas).
  final NumberLevel numberLevel;
  final VerifyFeedback feedback;
  final int resetAnim;
  final bool loading;
  final bool canUndo;

  /// 0 = nenhuma dica pedida neste número.
  final int hintLevel;
  final String? hintSolution;
  final bool hintMissing;

  /// Valores de cada lado na última verificação incorreta.
  final double? leftValue;
  final double? rightValue;

  /// Incrementa a cada erro: dispara a animação de tremida.
  final int failCount;

  /// Pontos ganhos no último acerto (e o multiplicador da sequência).
  final int lastPoints;
  final int lastMultiplier;

  /// Número escolhido que já tinha sido resolvido: acerto sem pontos novos.
  final bool alreadySolved;

  /// Melhor solução: pontos já ganhos neste número e complexidade da última
  /// solução certa (para mostrar e para "tentar melhorar").
  final int bestAwarded;
  final int? lastComplexity;

  /// Depois do acerto a equação fica travada até avançar.
  bool get locked => feedback == VerifyFeedback.correct;

  /// Nada pode ser mexido: acertou, acabou o tempo ou o diário já foi feito.
  bool get frozen => locked || mode.timeUp || mode.dailyDone;

  GameViewState copyWith({
    PuzzleState? puzzle,
    UserProgress? progress,
    ModeInfo? mode,
    NumberLevel? numberLevel,
    VerifyFeedback? feedback,
    int? resetAnim,
    bool? loading,
    bool? canUndo,
    int? hintLevel,
    String? hintSolution,
    bool? hintMissing,
    double? leftValue,
    double? rightValue,
    int? failCount,
    int? lastPoints,
    int? lastMultiplier,
    bool? alreadySolved,
    int? bestAwarded,
    int? lastComplexity,
  }) {
    return GameViewState(
      puzzle: puzzle ?? this.puzzle,
      progress: progress ?? this.progress,
      mode: mode ?? this.mode,
      numberLevel: numberLevel ?? this.numberLevel,
      feedback: feedback ?? this.feedback,
      resetAnim: resetAnim ?? this.resetAnim,
      loading: loading ?? this.loading,
      canUndo: canUndo ?? this.canUndo,
      hintLevel: hintLevel ?? this.hintLevel,
      hintSolution: hintSolution ?? this.hintSolution,
      hintMissing: hintMissing ?? this.hintMissing,
      leftValue: leftValue ?? this.leftValue,
      rightValue: rightValue ?? this.rightValue,
      failCount: failCount ?? this.failCount,
      lastPoints: lastPoints ?? this.lastPoints,
      lastMultiplier: lastMultiplier ?? this.lastMultiplier,
      alreadySolved: alreadySolved ?? this.alreadySolved,
      bestAwarded: bestAwarded ?? this.bestAwarded,
      lastComplexity: lastComplexity ?? this.lastComplexity,
    );
  }
}

class GameNotifier extends StateNotifier<GameViewState> {
  GameNotifier(this._ref, this._repo, this._sound)
      : super(GameViewState(
          puzzle: PuzzleState(
            digits: const [3, 4, 5, 6],
            difficulty: Difficulty.easy,
          ),
          progress: const UserProgress(),
          loading: true,
        )) {
    _bootstrap();
  }

  final Ref _ref;
  final ProgressRepository _repo;
  final SoundService _sound;
  final List<PuzzleState> _history = [];
  Timer? _ticker;

  String get _uid => _ref.read(authProvider).uid;
  SharedPreferences get _prefs => _ref.read(sharedPrefsProvider);

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _bootstrap() async {
    final progress = await _loadWithGuestMerge();
    if (!mounted) return;
    const d = Difficulty.easy;
    final level = NumberLevel.values.where((l) => l.name == _prefs.getString('number_level')).firstOrNull ??
        NumberLevel.any;
    final n = nextPuzzleNumber(
      solved: progress.solved,
      skipped: progress.skipped,
      difficulty: d,
      numberLevel: level,
    );
    state = GameViewState(
      puzzle: PuzzleState(digits: digitsOf(n), difficulty: d),
      progress: progress,
      numberLevel: level,
    );
    // Volta ao último modo "tranquilo" (clássico, zen ou sequência).
    final saved = GameMode.values.where((m) => m.name == _prefs.getString('game_mode')).firstOrNull;
    if (saved != null && saved != GameMode.classic && saved.resumable) setMode(saved, sound: false);
  }

  /// O progresso jogado como convidado passa para a conta no primeiro login.
  Future<UserProgress> _loadWithGuestMerge() async {
    final uid = _uid;
    final own = await _repo.load(uid);
    if (uid == kGuestUid) return own;
    final guest = await _repo.load(kGuestUid);
    if (guest.solved.isEmpty && guest.skipped.isEmpty) return own;
    final merged = mergeGuestInto(own, guest);
    await _repo.save(uid, merged);
    await _repo.save(kGuestUid, const UserProgress());
    return merged;
  }

  /// Troca a expressão guardando a anterior para "Desfazer".
  void _edit(PuzzleState next, {bool sound = true}) {
    if (identical(next, state.puzzle)) return;
    _history.add(state.puzzle);
    if (_history.length > 100) _history.removeAt(0);
    state = state.copyWith(
      puzzle: next,
      feedback: VerifyFeedback.none,
      canUndo: true,
    );
    if (sound) _sound.playPlace();
  }

  void _newPuzzle(int number, Difficulty d, UserProgress progress, {ModeInfo? mode}) {
    // (sons de pular/avançar/trocar nível ficam em quem chama)
    _history.clear();
    state = GameViewState(
      puzzle: PuzzleState(digits: digitsOf(number), difficulty: d),
      progress: progress,
      mode: mode ?? state.mode,
      numberLevel: state.numberLevel,
      resetAnim: state.resetAnim + 1,
      failCount: state.failCount,
    );
  }

  int _randomNumber(Difficulty d, UserProgress p) {
    if (state.mode.mode == GameMode.best) return _bestNumber(p);
    return nextPuzzleNumber(
      solved: p.solved,
      skipped: p.skipped,
      difficulty: d,
      numberLevel: state.numberLevel,
    );
  }

  /// Melhor solução: só números com complexidade ótima conhecida.
  int _bestNumber(UserProgress p) {
    var pool = bestPool(state.numberLevel);
    if (pool.isEmpty) pool = bestPool(NumberLevel.any);
    final blocked = {...p.solved, ...p.skipped};
    final fresh = pool.difference(blocked).toList();
    final list = fresh.isNotEmpty ? fresh : pool.toList();
    return list[DateTime.now().microsecondsSinceEpoch % list.length];
  }

  /// Dificuldade do número desejada (as ferramentas continuam as mesmas).
  void setNumberLevel(NumberLevel level) {
    if (level == state.numberLevel) return;
    final available = state.mode.mode == GameMode.best
        ? bestPoolSize(level)
        : poolSize(state.puzzle.difficulty, level);
    if (available == 0) return;
    _prefs.setString('number_level', level.name);
    state = state.copyWith(numberLevel: level);
    _sound.playClick();
    final m = state.mode.mode;
    if (m == GameMode.daily || m == GameMode.chosen) return;
    if (m == GameMode.timeAttack) {
      setMode(GameMode.timeAttack, sound: false);
      return;
    }
    final d = state.puzzle.difficulty;
    _newPuzzle(_randomNumber(d, state.progress), d, state.progress);
  }

  // ---------------------------------------------------------------------------
  // Modos

  void setMode(GameMode m, {bool sound = true}) {
    _ticker?.cancel();
    if (sound) _sound.playClick();
    if (m.resumable) _prefs.setString('game_mode', m.name);
    final p = state.progress;
    final d = state.puzzle.difficulty;
    switch (m) {
      case GameMode.classic:
      case GameMode.zen:
        _newPuzzle(_randomNumber(d, p), d, p, mode: ModeInfo(mode: m));
      case GameMode.streak:
        _newPuzzle(_randomNumber(d, p), d, p,
            mode: ModeInfo(mode: m, bestStreak: _prefs.getInt('best_streak') ?? 0));
      case GameMode.timeAttack:
        _newPuzzle(_randomNumber(d, p), d, p,
            mode: ModeInfo(mode: m, bestRun: _prefs.getInt('ta_best_${d.name}') ?? 0));
        _startTicker();
      case GameMode.daily:
        final daily = _ref.read(dailyServiceProvider);
        final day = dailyKey();
        final result = daily.localResult(day);
        final started = daily.startedAt(day);
        _newPuzzle(dailyNumber(day), kDailyDifficulty, p,
            mode: ModeInfo(
              mode: m,
              dailyDay: day,
              dailyResult: result,
              dailyElapsed: DateTime.now().difference(started).inSeconds,
            ));
        if (result == null) _startTicker();
      case GameMode.chosen:
        state = state.copyWith(mode: const ModeInfo(mode: GameMode.chosen, wantsPick: true));
      case GameMode.best:
        // "Dificílimo" não tem solução ótima conhecida.
        if (bestPoolSize(state.numberLevel) == 0) state = state.copyWith(numberLevel: NumberLevel.any);
        state = state.copyWith(mode: const ModeInfo(mode: GameMode.best));
        _newPuzzle(_bestNumber(p), kBestDifficulty, p);
    }
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    if (!mounted) return;
    final m = state.mode;
    if (m.mode == GameMode.timeAttack && !m.timeUp) {
      final left = m.timeLeft - 1;
      if (left > 0) {
        state = state.copyWith(mode: m.copyWith(timeLeft: left));
        return;
      }
      _ticker?.cancel();
      final best = m.runSolved > m.bestRun ? m.runSolved : m.bestRun;
      _prefs.setInt('ta_best_${state.puzzle.difficulty.name}', best);
      state = state.copyWith(mode: m.copyWith(timeLeft: 0, timeUp: true, bestRun: best));
      _sound.playSuccess();
    } else if (m.mode == GameMode.daily && m.dailyResult == null) {
      final started = _ref.read(dailyServiceProvider).startedAt(m.dailyDay!);
      state = state.copyWith(mode: m.copyWith(dailyElapsed: DateTime.now().difference(started).inSeconds));
    }
  }

  /// Contra o relógio: nova rodada de 3 minutos.
  void restartRun() => setMode(GameMode.timeAttack);

  /// Número escolhido pelo jogador.
  ChosenResult playChosen(int number) {
    if (number < 1000 || number > 9999) return ChosenResult.outOfRange;
    final d = state.puzzle.difficulty;
    if (!isSolvableFor(number, d)) return ChosenResult.unsolvable;
    _newPuzzle(number, d, state.progress, mode: state.mode.copyWith(wantsPick: false));
    _sound.playNext();
    return ChosenResult.ok;
  }

  void cancelPick() {
    if (state.mode.mode != GameMode.chosen) return;
    state = state.copyWith(mode: state.mode.copyWith(wantsPick: false));
  }

  void requestPick() {
    _sound.playClick();
    state = state.copyWith(mode: state.mode.copyWith(wantsPick: true));
  }

  // ---------------------------------------------------------------------------
  // Jogo

  Future<void> reloadProgress() async {
    state = state.copyWith(loading: true);
    final progress = await _repo.load(_uid);
    if (!mounted) return;
    final d = state.puzzle.difficulty;
    _history.clear();
    state = GameViewState(
      puzzle: PuzzleState(digits: digitsOf(_randomNumber(d, progress)), difficulty: d),
      progress: progress,
      mode: state.mode,
      numberLevel: state.numberLevel,
    );
  }

  void setDifficulty(Difficulty d) {
    if (d == state.puzzle.difficulty || !state.mode.mode.choosesDifficulty) return;
    if (state.mode.mode == GameMode.chosen) {
      // Troca o nível e pede um número de novo.
      state = state.copyWith(
        puzzle: PuzzleState(digits: state.puzzle.digits, difficulty: d),
        mode: state.mode.copyWith(wantsPick: true),
        feedback: VerifyFeedback.none,
      );
      _sound.playClick();
      return;
    }
    // Ferramentas mais fracas podem não ter números nesse nível: volta a "qualquer".
    if (poolSize(d, state.numberLevel) == 0) {
      state = state.copyWith(numberLevel: NumberLevel.any);
      _prefs.setString('number_level', NumberLevel.any.name);
    }
    _newPuzzle(_randomNumber(d, state.progress), d, state.progress);
    _sound.playClick();
    // Recorde e cronômetro do contra o relógio são por nível.
    if (state.mode.mode == GameMode.timeAttack) setMode(GameMode.timeAttack, sound: false);
  }

  /// [silent]: seleção por arrastar por cima (sem som a cada passada).
  void selectSlot(SlotId id, {bool silent = false}) {
    if (state.frozen) return;
    if (!silent && state.puzzle.selectedSlot != id) _sound.playSelect();
    state = state.copyWith(
      puzzle: state.puzzle.copyWith(selectedSlot: id),
      feedback: VerifyFeedback.none,
    );
  }

  void stamp(String op) {
    if (state.frozen) return;
    _edit(state.puzzle.stamp(op));
  }

  void drop(SlotId target, OpDrag drag, int index) {
    if (state.frozen) return;
    _edit(state.puzzle.place(
      target,
      index,
      drag.op,
      from: drag.slot,
      fromIndex: drag.index,
    ));
  }

  void removePlaced(SlotId slot, int index) {
    if (state.frozen) return;
    _edit(state.puzzle.removeAt(slot, index), sound: false);
    _sound.playRemove();
  }

  void backspace() {
    if (state.frozen) return;
    final before = state.puzzle;
    _edit(state.puzzle.backspace(), sound: false);
    if (!identical(before, state.puzzle)) _sound.playRemove();
  }

  /// Revela a próxima dica (custa 1 ponto, exceto no zen; no diário, +30 s).
  void requestHint() {
    if (state.frozen || state.hintLevel >= kMaxHints || !state.mode.mode.allowsHints) return;
    final solution =
        state.hintSolution ?? solveNumber(state.puzzle.number, state.puzzle.difficulty);
    if (solution == null) {
      state = state.copyWith(hintMissing: true);
      return;
    }
    state = state.copyWith(
      hintSolution: solution,
      hintLevel: state.hintLevel + 1,
    );
    _sound.playHint();
  }

  /// Muda o espaço selecionado com as setas do teclado.
  void moveSelection(int delta) {
    if (state.frozen) return;
    const order = SlotId.values;
    final current = state.puzzle.selectedSlot;
    final next = current == null
        ? SlotId.mid0
        : order[(order.indexOf(current) + delta).clamp(0, order.length - 1)];
    selectSlot(next);
  }

  void undo() {
    if (state.frozen || _history.isEmpty) return;
    final prev = _history.removeLast();
    state = state.copyWith(
      puzzle: prev,
      feedback: VerifyFeedback.none,
      canUndo: _history.isNotEmpty,
    );
    _sound.playUndo();
  }

  void clearOps() {
    if (state.frozen) return;
    final cleared = state.puzzle.clearOperators();
    if (cleared.displayExpression == state.puzzle.displayExpression) return;
    _edit(cleared, sound: false);
    state = state.copyWith(resetAnim: state.resetAnim + 1);
    _sound.playClear();
  }

  Future<void> verify() async {
    if (state.frozen) return;
    final result = evaluateExpression(
      state.puzzle.displayExpression,
      state.puzzle.difficulty,
    );

    if (!result.isOk) {
      final fb = switch (result.error) {
        'missingEquals' => VerifyFeedback.missingEquals,
        'nonIntegerDivision' => VerifyFeedback.nonIntegerDivision,
        'divByZero' => VerifyFeedback.divByZero,
        'negativeRoot' => VerifyFeedback.negativeRoot,
        'badFactorial' => VerifyFeedback.badFactorial,
        'unbalanced' => VerifyFeedback.unbalanced,
        'missingNumber' => VerifyFeedback.missingNumber,
        _ => VerifyFeedback.invalid,
      };
      // Feedback na hora; som não bloqueia a UI.
      state = state.copyWith(feedback: fb, failCount: state.failCount + 1);
      _sound.playFail();
      return;
    }

    if (!result.equal) {
      state = state.copyWith(
        feedback: VerifyFeedback.incorrect,
        leftValue: result.left,
        rightValue: result.right,
        failCount: state.failCount + 1,
      );
      _sound.playFail();
      return;
    }

    final solvedNum = state.puzzle.number;
    final d = state.puzzle.difficulty;
    // Pontos das ferramentas + bônus pela dificuldade do número.
    final base = pointsFor(d) + NumberLevel.of(solvedNum).bonus;
    final withHints = (base - state.hintLevel).clamp(0, base);
    var mode = state.mode;
    var points = withHints;
    var multiplier = 1;
    var alreadySolved = false;

    switch (mode.mode) {
      case GameMode.zen:
        points = 0;
      case GameMode.streak:
        // Dica quebra a sequência; sem dica, ela cresce e multiplica.
        final streak = state.hintLevel > 0 ? 0 : mode.streak + 1;
        multiplier = streakMultiplier(streak);
        points = withHints * multiplier;
        final best = streak > mode.bestStreak ? streak : mode.bestStreak;
        if (best != mode.bestStreak) _prefs.setInt('best_streak', best);
        mode = mode.copyWith(streak: streak, bestStreak: best);
      case GameMode.timeAttack:
        mode = mode.copyWith(runSolved: mode.runSolved + 1);
      case GameMode.chosen:
        alreadySolved = state.progress.solved.contains(solvedNum);
        if (alreadySolved) points = 0;
      case GameMode.daily:
        _ticker?.cancel();
        final seconds = mode.dailyElapsed + state.hintLevel * kDailyHintPenalty;
        mode = mode.copyWith(dailyResult: seconds);
        // ignore: unawaited_futures
        _ref.read(dailyServiceProvider).submit(mode.dailyDay!, seconds, state.hintLevel);
      case GameMode.best:
        // Quanto mais perto da complexidade mínima, mais pontos; ao melhorar
        // o mesmo número, ganha só a diferença.
        final yours = expressionComplexity(state.puzzle.displayExpression);
        final optimal = optimalComplexity(solvedNum) ?? yours;
        final total = bestPoints(optimal: optimal, yours: yours, hints: state.hintLevel);
        points = (total - state.bestAwarded).clamp(0, 10);
        state = state.copyWith(lastComplexity: yours, bestAwarded: total > state.bestAwarded ? total : state.bestAwarded);
      case GameMode.classic:
        break;
    }

    final expr = state.puzzle.displayExpression;
    final nextProgress = state.progress.copyWith(
      score: state.progress.score + points,
      solved: state.progress.withSolved(solvedNum),
      solutions: {
        ...state.progress.solutions,
        solvedNum: SavedSolution(expression: expr, difficulty: d),
      },
    );
    state = state.copyWith(
      progress: nextProgress,
      mode: mode,
      feedback: VerifyFeedback.correct,
      lastPoints: points,
      lastMultiplier: multiplier,
      alreadySolved: alreadySolved,
    );
    _sound.playSuccess();
    // ignore: unawaited_futures
    _repo.save(_uid, nextProgress);

    // Contra o relógio: passa sozinho para o próximo, sem perder tempo.
    if (mode.mode == GameMode.timeAttack) {
      final puzzleAtSolve = state.puzzle;
      Future.delayed(const Duration(milliseconds: 700), () {
        if (mounted && identical(state.puzzle, puzzleAtSolve) && !state.mode.timeUp) advance();
      });
    }
  }

  /// Melhor solução: volta a editar o mesmo número para baixar a complexidade.
  void improve() {
    if (!state.locked || state.mode.mode != GameMode.best) return;
    state = state.copyWith(feedback: VerifyFeedback.none);
    _sound.playClick();
  }

  void advance() {
    if (state.feedback != VerifyFeedback.correct) return;
    switch (state.mode.mode) {
      case GameMode.chosen:
        state = state.copyWith(mode: state.mode.copyWith(wantsPick: true));
        _sound.playClick();
        return;
      case GameMode.daily:
        return; // um por dia
      default:
        final d = state.puzzle.difficulty;
        _newPuzzle(_randomNumber(d, state.progress), d, state.progress);
        _sound.playNext();
    }
  }

  Future<void> skip() async {
    if (state.frozen || state.mode.mode == GameMode.daily) return;
    if (state.mode.mode == GameMode.chosen) {
      requestPick();
      return;
    }
    final num = state.puzzle.number;
    final nextProgress = state.progress.copyWith(
      skipped: {...state.progress.skipped, num},
    );
    final d = state.puzzle.difficulty;
    // Pular zera a sequência.
    final mode = state.mode.mode == GameMode.streak ? state.mode.copyWith(streak: 0) : state.mode;
    // Troca o número na hora; a gravação na nuvem segue em segundo plano.
    _newPuzzle(_randomNumber(d, nextProgress), d, nextProgress, mode: mode);
    _sound.playSkip();
    await _repo.save(_uid, nextProgress);
  }
}

const kGuestUid = 'guest_local';

int pointsFor(Difficulty d) => switch (d) {
      Difficulty.easy => 1,
      Difficulty.intermediate => 2,
      Difficulty.advanced => 3,
      Difficulty.hard => 5,
    };

/// Junta o progresso de convidado ao da conta, somando pontos só de números novos.
UserProgress mergeGuestInto(UserProgress account, UserProgress guest) {
  var bonus = 0;
  for (final n in guest.solved) {
    if (account.solved.contains(n)) continue;
    bonus += pointsFor(guest.solutions[n]?.difficulty ?? Difficulty.easy);
  }
  return account.mergeWith(guest).copyWith(score: account.score + bonus);
}

final gameProvider = StateNotifierProvider<GameNotifier, GameViewState>((ref) {
  // Recria o jogo quando o usuário muda (convidado → conta, logout…), para
  // nunca gravar o progresso de um usuário no documento de outro.
  ref.watch(authProvider.select((a) => a.uid));
  return GameNotifier(
    ref,
    ref.watch(progressRepositoryProvider),
    ref.watch(soundServiceProvider),
  );
});

/// Future usado pela tela de progresso com FutureBuilder.
final progressFutureProvider = FutureProvider<UserProgress>((ref) async {
  final uid = ref.watch(authProvider).uid;
  return ref.watch(progressRepositoryProvider).load(uid);
});
