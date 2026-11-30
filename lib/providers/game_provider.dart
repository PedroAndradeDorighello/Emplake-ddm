import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/difficulty.dart';
import '../models/puzzle_state.dart';
import '../models/user_progress.dart';
import '../services/expression_evaluator.dart';
import '../services/progress_repository.dart';
import '../services/puzzle_generator.dart';
import '../services/sound_service.dart';
import 'auth_provider.dart';

enum VerifyFeedback { none, correct, incorrect, invalid, missingEquals, nonIntegerDivision }

class GameViewState {
  GameViewState({
    required this.puzzle,
    required this.progress,
    this.feedback = VerifyFeedback.none,
    this.resetAnim = 0,
    this.loading = false,
    this.canUndo = false,
  });

  final PuzzleState puzzle;
  final UserProgress progress;
  final VerifyFeedback feedback;
  final int resetAnim;
  final bool loading;
  final bool canUndo;

  /// Depois do acerto a equação fica travada até avançar.
  bool get locked => feedback == VerifyFeedback.correct;

  GameViewState copyWith({
    PuzzleState? puzzle,
    UserProgress? progress,
    VerifyFeedback? feedback,
    int? resetAnim,
    bool? loading,
    bool? canUndo,
  }) {
    return GameViewState(
      puzzle: puzzle ?? this.puzzle,
      progress: progress ?? this.progress,
      feedback: feedback ?? this.feedback,
      resetAnim: resetAnim ?? this.resetAnim,
      loading: loading ?? this.loading,
      canUndo: canUndo ?? this.canUndo,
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
    _history.clear();
    state = GameViewState(
      puzzle: PuzzleState(digits: digitsOf(number), difficulty: d),
      progress: progress,
      resetAnim: state.resetAnim + 1,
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
  }

  void selectSlot(SlotId id) {
    if (state.locked) return;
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
  }

  void backspace() {
    if (state.locked) return;
    _edit(state.puzzle.backspace(), sound: false);
  }

  void undo() {
    if (state.locked || _history.isEmpty) return;
    final prev = _history.removeLast();
    state = state.copyWith(
      puzzle: prev,
      feedback: VerifyFeedback.none,
      canUndo: _history.isNotEmpty,
    );
  }

  void clearOps() {
    if (state.locked) return;
    final cleared = state.puzzle.clearOperators();
    if (cleared.displayExpression == state.puzzle.displayExpression) return;
    _edit(cleared, sound: false);
    state = state.copyWith(resetAnim: state.resetAnim + 1);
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
        _ => VerifyFeedback.invalid,
      };
      // Feedback na hora; som não bloqueia a UI.
      state = state.copyWith(feedback: fb);
      _sound.playFail();
      return;
    }

    if (result.equal) {
      final solvedNum = state.puzzle.number;
      final d = state.puzzle.difficulty;
      final expr = state.puzzle.displayExpression;
      final nextProgress = state.progress.copyWith(
        score: state.progress.score + pointsFor(d),
        solved: state.progress.withSolved(solvedNum),
        solutions: {
          ...state.progress.solutions,
          solvedNum: SavedSolution(expression: expr, difficulty: d),
        },
      );
      state = state.copyWith(
        progress: nextProgress,
        feedback: VerifyFeedback.correct,
      );
      _sound.playSuccess();
      // ignore: unawaited_futures
      _repo.save(_uid, nextProgress);
    } else {
      state = state.copyWith(feedback: VerifyFeedback.incorrect);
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
