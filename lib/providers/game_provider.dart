import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/difficulty.dart';
import '../models/puzzle_state.dart';
import '../models/user_progress.dart';
import '../services/expression_evaluator.dart';
import '../services/progress_repository.dart';
import '../services/puzzle_generator.dart';
import '../services/solver.dart';
import '../services/sound_service.dart';
import 'auth_provider.dart';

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

class GameViewState {
  GameViewState({
    required this.puzzle,
    required this.progress,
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
  });

  final PuzzleState puzzle;
  final UserProgress progress;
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

  /// Pontos ganhos no último acerto.
  final int lastPoints;

  /// Depois do acerto a equação fica travada até avançar.
  bool get locked => feedback == VerifyFeedback.correct;

  GameViewState copyWith({
    PuzzleState? puzzle,
    UserProgress? progress,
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
  }) {
    return GameViewState(
      puzzle: puzzle ?? this.puzzle,
      progress: progress ?? this.progress,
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

  String get _uid => _ref.read(authProvider).uid;

  Future<void> _bootstrap() async {
    final progress = await _loadWithGuestMerge();
    if (!mounted) return;
    const d = Difficulty.easy;
    final n = nextPuzzleNumber(
      solved: progress.solved,
      skipped: progress.skipped,
      difficulty: d,
    );
    state = GameViewState(
      puzzle: PuzzleState(digits: digitsOf(n), difficulty: d),
      progress: progress,
    );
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

  void _newPuzzle(int number, Difficulty d, UserProgress progress) {
    // (sons de pular/avançar/trocar nível ficam em quem chama)
    _history.clear();
    state = GameViewState(
      puzzle: PuzzleState(digits: digitsOf(number), difficulty: d),
      progress: progress,
      resetAnim: state.resetAnim + 1,
      failCount: state.failCount,
    );
  }

  Future<void> reloadProgress() async {
    state = state.copyWith(loading: true);
    final progress = await _repo.load(_uid);
    if (!mounted) return;
    final d = state.puzzle.difficulty;
    final n = nextPuzzleNumber(
      solved: progress.solved,
      skipped: progress.skipped,
      difficulty: d,
    );
    _history.clear();
    state = GameViewState(
      puzzle: PuzzleState(digits: digitsOf(n), difficulty: d),
      progress: progress,
    );
  }

  void setDifficulty(Difficulty d) {
    if (d == state.puzzle.difficulty) return;
    final n = nextPuzzleNumber(
      solved: state.progress.solved,
      skipped: state.progress.skipped,
      difficulty: d,
    );
    _newPuzzle(n, d, state.progress);
    _sound.playClick();
  }

  /// [silent]: seleção por arrastar por cima (sem som a cada passada).
  void selectSlot(SlotId id, {bool silent = false}) {
    if (state.locked) return;
    if (!silent && state.puzzle.selectedSlot != id) _sound.playSelect();
    state = state.copyWith(
      puzzle: state.puzzle.copyWith(selectedSlot: id),
      feedback: VerifyFeedback.none,
    );
  }

  void stamp(String op) {
    if (state.locked) return;
    _edit(state.puzzle.stamp(op));
  }

  void drop(SlotId target, OpDrag drag, int index) {
    if (state.locked) return;
    _edit(state.puzzle.place(
      target,
      index,
      drag.op,
      from: drag.slot,
      fromIndex: drag.index,
    ));
  }

  void removePlaced(SlotId slot, int index) {
    if (state.locked) return;
    _edit(state.puzzle.removeAt(slot, index), sound: false);
    _sound.playRemove();
  }

  void backspace() {
    if (state.locked) return;
    final before = state.puzzle;
    _edit(state.puzzle.backspace(), sound: false);
    if (!identical(before, state.puzzle)) _sound.playRemove();
  }

  /// Revela a próxima dica (cada uma custa 1 ponto neste número).
  void requestHint() {
    if (state.locked || state.hintLevel >= kMaxHints) return;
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
    if (state.locked) return;
    const order = SlotId.values;
    final current = state.puzzle.selectedSlot;
    final next = current == null
        ? SlotId.mid0
        : order[(order.indexOf(current) + delta).clamp(0, order.length - 1)];
    selectSlot(next);
  }

  void undo() {
    if (state.locked || _history.isEmpty) return;
    final prev = _history.removeLast();
    state = state.copyWith(
      puzzle: prev,
      feedback: VerifyFeedback.none,
      canUndo: _history.isNotEmpty,
    );
    _sound.playUndo();
  }

  void clearOps() {
    if (state.locked) return;
    final cleared = state.puzzle.clearOperators();
    if (cleared.displayExpression == state.puzzle.displayExpression) return;
    _edit(cleared, sound: false);
    state = state.copyWith(resetAnim: state.resetAnim + 1);
    _sound.playClear();
  }

  Future<void> verify() async {
    if (state.locked) return;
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

    if (result.equal) {
      final solvedNum = state.puzzle.number;
      final d = state.puzzle.difficulty;
      final expr = state.puzzle.displayExpression;
      final points = (pointsFor(d) - state.hintLevel).clamp(0, pointsFor(d));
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
        feedback: VerifyFeedback.correct,
        lastPoints: points,
      );
      _sound.playSuccess();
      // ignore: unawaited_futures
      _repo.save(_uid, nextProgress);
    } else {
      state = state.copyWith(
        feedback: VerifyFeedback.incorrect,
        leftValue: result.left,
        rightValue: result.right,
        failCount: state.failCount + 1,
      );
      _sound.playFail();
    }
  }

  void advance() {
    if (state.feedback != VerifyFeedback.correct) return;
    final d = state.puzzle.difficulty;
    final next = nextPuzzleNumber(
      solved: state.progress.solved,
      skipped: state.progress.skipped,
      difficulty: d,
    );
    _newPuzzle(next, d, state.progress);
    _sound.playNext();
  }

  Future<void> skip() async {
    if (state.locked) return;
    final num = state.puzzle.number;
    final nextProgress = state.progress.copyWith(
      skipped: {...state.progress.skipped, num},
    );
    final d = state.puzzle.difficulty;
    final next = nextPuzzleNumber(
      solved: nextProgress.solved,
      skipped: nextProgress.skipped,
      difficulty: d,
    );
    // Troca o número na hora; a gravação na nuvem segue em segundo plano.
    _newPuzzle(next, d, nextProgress);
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
