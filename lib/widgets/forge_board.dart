import 'package:flutter/material.dart';

import '../models/puzzle_state.dart';
import '../theme/screen_scale.dart';

/// UI única: "Forja de equações" — dígitos em lingotes, encaixes como moldes.
class ForgeBoard extends StatefulWidget {
  const ForgeBoard({
    super.key,
    required this.puzzle,
    required this.resetKey,
    required this.onSelect,
    required this.onDrop,
    required this.onRemove,
    this.locked = false,
  });

  final PuzzleState puzzle;

  /// Equação já acertada: nada pode ser movido até avançar.
  final bool locked;
  final int resetKey;
  final ValueChanged<SlotId> onSelect;
  final void Function(SlotId slot, OpDrag drag, int index) onDrop;
  final void Function(SlotId slot, int index) onRemove;

  @override
  State<ForgeBoard> createState() => _ForgeBoardState();
}

class _DragGhost extends ChangeNotifier {
  SlotId? slot;
  int? index;
  OpDrag? drag;

  void hover(SlotId slot, int index, OpDrag drag) {
    if (this.slot == slot && this.index == index && _sameDrag(this.drag, drag))
      return;
    this.slot = slot;
    this.index = index;
    this.drag = drag;
    notifyListeners();
  }

  void leave(SlotId slot) {
    if (this.slot != slot) return;
    clear();
  }

  void clear() {
    if (slot == null && drag == null) return;
    slot = null;
    index = null;
    drag = null;
    notifyListeners();
  }
}

bool _sameDrag(OpDrag? a, OpDrag? b) =>
    a?.op == b?.op && a?.slot == b?.slot && a?.index == b?.index;

class _ForgeBoardState extends State<ForgeBoard> {
  final _ghost = _DragGhost();

  @override
  void dispose() {
    _ghost.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final puzzle = widget.puzzle;
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final digitSize = ScreenScale.of(context)
            .digitSize(constraints.maxWidth);
        return TweenAnimationBuilder<double>(
          key: ValueKey(widget.resetKey),
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 520),
          curve: Curves.easeOutBack,
          builder: (context, t, child) {
            return Opacity(
              opacity: t.clamp(0.0, 1.0),
              child: Transform.translate(
                offset: Offset(0, (1 - t) * 18),
                child: child,
              ),
            );
          },
          // Matemática é sempre da esquerda para a direita, mesmo em árabe/urdu.
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _SlotChip(
                    height: digitSize * 1.15,
                    slot: SlotId.prefix,
                    selected:
                        !widget.locked && puzzle.selectedSlot == SlotId.prefix,
                    locked: widget.locked,
                    raw: puzzle.prefix,
                    ghost: _ghost,
                    onTap: () => widget.onSelect(SlotId.prefix),
                    onDrop: (drag, index) =>
                        widget.onDrop(SlotId.prefix, drag, index),
                    onRemove: (index) => widget.onRemove(SlotId.prefix, index),
                    hint: true,
                  ),
                  _DigitIngot(
                    digit: puzzle.digits[0],
                    size: digitSize,
                    color: scheme.primary,
                  ),
                  _SlotChip(
                    height: digitSize * 1.15,
                    slot: SlotId.mid0,
                    selected:
                        !widget.locked && puzzle.selectedSlot == SlotId.mid0,
                    locked: widget.locked,
                    raw: puzzle.mids[0],
                    ghost: _ghost,
                    onTap: () => widget.onSelect(SlotId.mid0),
                    onDrop: (drag, index) =>
                        widget.onDrop(SlotId.mid0, drag, index),
                    onRemove: (index) => widget.onRemove(SlotId.mid0, index),
                  ),
                  _DigitIngot(
                    digit: puzzle.digits[1],
                    size: digitSize,
                    color: scheme.primary,
                  ),
                  _SlotChip(
                    height: digitSize * 1.15,
                    slot: SlotId.mid1,
                    selected:
                        !widget.locked && puzzle.selectedSlot == SlotId.mid1,
                    locked: widget.locked,
                    raw: puzzle.mids[1],
                    ghost: _ghost,
                    onTap: () => widget.onSelect(SlotId.mid1),
                    onDrop: (drag, index) =>
                        widget.onDrop(SlotId.mid1, drag, index),
                    onRemove: (index) => widget.onRemove(SlotId.mid1, index),
                  ),
                  _DigitIngot(
                    digit: puzzle.digits[2],
                    size: digitSize,
                    color: scheme.primary,
                  ),
                  _SlotChip(
                    height: digitSize * 1.15,
                    slot: SlotId.mid2,
                    selected:
                        !widget.locked && puzzle.selectedSlot == SlotId.mid2,
                    locked: widget.locked,
                    raw: puzzle.mids[2],
                    ghost: _ghost,
                    onTap: () => widget.onSelect(SlotId.mid2),
                    onDrop: (drag, index) =>
                        widget.onDrop(SlotId.mid2, drag, index),
                    onRemove: (index) => widget.onRemove(SlotId.mid2, index),
                  ),
                  _DigitIngot(
                    digit: puzzle.digits[3],
                    size: digitSize,
                    color: scheme.primary,
                  ),
                  _SlotChip(
                    height: digitSize * 1.15,
                    slot: SlotId.suffix,
                    selected:
                        !widget.locked && puzzle.selectedSlot == SlotId.suffix,
                    locked: widget.locked,
                    raw: puzzle.suffix,
                    ghost: _ghost,
                    onTap: () => widget.onSelect(SlotId.suffix),
                    onDrop: (drag, index) =>
                        widget.onDrop(SlotId.suffix, drag, index),
                    onRemove: (index) => widget.onRemove(SlotId.suffix, index),
                    hint: true,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DigitIngot extends StatelessWidget {
  const _DigitIngot({
    required this.digit,
    required this.size,
    required this.color,
  });

  final int digit;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 1.15,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(color, Colors.white, 0.25)!,
            color,
            Color.lerp(color, Colors.black, 0.35)!,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.35),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: FittedBox(
          child: Text(
            '$digit',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 32,
              shadows: [Shadow(blurRadius: 4, color: Colors.black45)],
            ),
          ),
        ),
      ),
    );
  }
}

class _SlotChip extends StatefulWidget {
  const _SlotChip({
    required this.height,
    required this.slot,
    required this.raw,
    required this.ghost,
    required this.onTap,
    required this.onDrop,
    required this.onRemove,
    this.hint = false,
    this.selected = false,
    this.locked = false,
  });

  final double height;
  final SlotId slot;
  final String raw;
  final _DragGhost ghost;
  final VoidCallback onTap;
  final void Function(OpDrag drag, int index) onDrop;
  final ValueChanged<int> onRemove;
  final bool hint;
  final bool selected;
  final bool locked;

  @override
  State<_SlotChip> createState() => _SlotChipState();
}

class _SlotChipState extends State<_SlotChip> {
  double get _tokenSize => widget.height / 1.15 * 0.78;

  /// Vão que realmente muda a expressão. O vão de origem não abre sombra nova.
  int? _openGap(int count) {
    final ghost = widget.ghost;
    if (ghost.slot != widget.slot || ghost.index == null || ghost.drag == null)
      return null;
    final index = ghost.index!.clamp(0, count);
    if (PuzzleState.sameSpot(
      widget.slot,
      index,
      from: ghost.drag!.slot,
      fromIndex: ghost.drag!.index,
    )) {
      return null;
    }
    return index;
  }

  double _restGap(int count, bool compact) {
    if (count > 0) return 12;
    // Vãos vazios largos o bastante para acertar com o dedo.
    return widget.hint ? (compact ? 36.0 : 48.0) : (compact ? 30.0 : 40.0);
  }

  int _indexAt(Offset global, int count, bool compact) {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || count == 0) return 0;
    final x = box.globalToLocal(global).dx;
    final gap = _restGap(count, compact);
    final tokenW = _tokenSize;
    final open = _openGap(count);
    var cursor = 0.0;
    for (var i = 0; i <= count; i++) {
      final gapW = open == i ? (gap > tokenW ? gap : tokenW) : gap;
      if (i == count) return count;
      final mid = cursor + gapW + tokenW / 2;
      if (x < mid) return i;
      cursor += gapW + tokenW;
    }
    return count;
  }

  bool _movedAway(int index) {
    final ghost = widget.ghost;
    final drag = ghost.drag;
    if (drag == null || drag.slot != widget.slot || drag.index != index)
      return false;
    if (ghost.slot == null || ghost.index == null) return false;
    return !PuzzleState.sameSpot(
      ghost.slot!,
      ghost.index!,
      from: drag.slot,
      fromIndex: drag.index,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.ghost,
      builder: (context, _) {
        final scheme = Theme.of(context).colorScheme;
        final compact = ScreenScale.of(context).compact;
        final tokens = PuzzleState.tokenize(widget.raw);
        final gap = _restGap(tokens.length, compact);
        final open = _openGap(tokens.length);
        final preview = open == null ? null : widget.ghost.drag?.op;

        return DragTarget<OpDrag>(
          onWillAcceptWithDetails: (_) => !widget.locked,
          onMove: (details) {
            final next = _indexAt(details.offset, tokens.length, compact);
            widget.ghost.hover(widget.slot, next, details.data);
            // Passar arrastando por cima conta como interação: este espaço
            // acende e o anterior apaga.
            if (!widget.selected && !widget.locked) widget.onTap();
          },
          onLeave: (_) => widget.ghost.leave(widget.slot),
          onAcceptWithDetails: (details) {
            final index = _indexAt(details.offset, tokens.length, compact);
            widget.ghost.clear();
            widget.onDrop(details.data, index);
          },
          builder: (context, candidate, rejected) {
            // Só um espaço aceso por vez: o da última interação.
            final highlight = widget.selected;
            return GestureDetector(
              onTap: widget.locked ? null : widget.onTap,
              behavior: HitTestBehavior.opaque,
              // Espaço selecionado fica destacado: é onde o toque num sinal vai cair.
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                height: widget.height,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: highlight
                      ? scheme.primaryContainer.withValues(alpha: 0.55)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: highlight ? scheme.primary : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < tokens.length; i++) ...[
                      _InsertGap(
                        width: open == i
                            ? (gap > _tokenSize ? gap : _tokenSize)
                            : gap,
                        height: widget.height,
                        op: open == i ? preview : null,
                        glyph: _tokenSize,
                        color: scheme.onSurface,
                      ),
                      _PlacedToken(
                        size: _tokenSize,
                        slot: widget.slot,
                        index: i,
                        op: tokens[i],
                        onRemove: widget.onRemove,
                        hideShadow: _movedAway(i),
                        locked: widget.locked,
                      ),
                    ],
                    _InsertGap(
                      width: open == tokens.length
                          ? (gap > _tokenSize ? gap : _tokenSize)
                          : gap,
                      height: widget.height,
                      op: open == tokens.length ? preview : null,
                      glyph: _tokenSize,
                      color: scheme.onSurface,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _InsertGap extends StatelessWidget {
  const _InsertGap({
    required this.width,
    required this.height,
    required this.glyph,
    required this.color,
    this.op,
  });

  final double width;
  final double height;
  final double glyph;
  final Color color;
  final String? op;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Center(
        child: op != null
            // Fantasma do sinal sendo arrastado — cobre o guia neste vão.
            ? Opacity(
                opacity: 0.45,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: SizedBox(
                    width: glyph,
                    height: glyph * 1.15,
                    child: FittedBox(
                      child: Text(
                        op!,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 32,
                          height: 1,
                          color: color,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            : Container(
                width: 2,
                height: height * 0.4,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
      ),
    );
  }
}

class _PlacedToken extends StatelessWidget {
  const _PlacedToken({
    required this.size,
    required this.slot,
    required this.index,
    required this.op,
    required this.onRemove,
    required this.hideShadow,
    this.locked = false,
  });

  final double size;
  final SlotId slot;
  final int index;
  final String op;
  final ValueChanged<int> onRemove;
  final bool hideShadow;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final tile = SizedBox(
      width: size,
      height: size * 1.15,
      child: FittedBox(
        child: Text(
          op,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 32,
            height: 1,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
    return Draggable<OpDrag>(
      maxSimultaneousDrags: locked ? 0 : 1,
      data: OpDrag.placed(op, slot, index),
      dragAnchorStrategy: pointerDragAnchorStrategy,
      feedback: _OpFeedback(op: op),
      childWhenDragging: hideShadow
          ? SizedBox(width: size, height: size * 1.15)
          : Opacity(opacity: 0.25, child: tile),
      onDragEnd: (details) {
        if (!details.wasAccepted) onRemove(index);
      },
      child: tile,
    );
  }
}

class OperatorStamps extends StatelessWidget {
  const OperatorStamps({
    super.key,
    required this.operators,
    required this.onStamp,
    this.enabled = true,
  });

  final List<String> operators;
  final ValueChanged<String> onStamp;
  final bool enabled;

  /// Grupos com cor própria: o = em destaque, depois aritmética, agrupamento,
  /// funções e arredondamento.
  static const _groups = <List<String>>[
    ['='],
    ['+', '-', '×', '÷'],
    ['(', ')', '|'],
    ['√', '∛', '!', '**'],
    ['⌊', '⌋', '⌈', '⌉'],
  ];

  static (Color, Color) _colors(ColorScheme s, int group) => switch (group) {
        0 => (s.primary, s.onPrimary),
        1 => (s.primaryContainer, s.onPrimaryContainer),
        2 => (s.secondaryContainer, s.onSecondaryContainer),
        3 => (s.tertiaryContainer, s.onTertiaryContainer),
        _ => (s.surfaceContainerHighest, s.onSurface),
      };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final groups = <Widget>[];
    for (var g = 0; g < _groups.length; g++) {
      final ops = _groups[g].where(operators.contains).toList();
      if (ops.isEmpty) continue;
      final (bg, fg) = _colors(scheme, g);
      groups.add(Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final op in ops)
            Draggable<OpDrag>(
              maxSimultaneousDrags: enabled ? 1 : 0,
              data: OpDrag.palette(op),
              dragAnchorStrategy: pointerDragAnchorStrategy,
              feedback: _OpFeedback(op: op),
              childWhenDragging: Opacity(
                opacity: 0.35,
                child: _OpFace(op: op, background: bg, foreground: fg),
              ),
              child: _OpFace(
                op: op,
                background: bg,
                foreground: fg,
                onTap: enabled ? () => onStamp(op) : null,
              ),
            ),
        ],
      ));
    }
    return Wrap(
      spacing: 16,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: groups,
    );
  }
}

class _OpFace extends StatelessWidget {
  const _OpFace({
    required this.op,
    required this.background,
    required this.foreground,
    this.onTap,
  });

  final String op;
  final Color background;
  final Color foreground;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      elevation: 1,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 52, minHeight: 48),
          child: Center(
            widthFactor: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Text(
                op,
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22, color: foreground),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OpFeedback extends StatelessWidget {
  const _OpFeedback({required this.op});

  final String op;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.secondaryContainer,
      borderRadius: BorderRadius.circular(8),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(
          op,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 20,
            color: scheme.onSecondaryContainer,
          ),
        ),
      ),
    );
  }
}
