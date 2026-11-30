import 'dart:math' as math;

import '../models/difficulty.dart';

/// Encontra uma solução (expressão com os 4 dígitos na ordem e um `=`) para
/// [number] no nível [difficulty], usando os símbolos da interface
/// (× ÷ √ ∛ ! ** ⌊⌋ ⌈⌉). Mesmas regras de tools/gen_solvable_by_difficulty.dart.
/// Devolve `null` se não achar.
String? solveNumber(int number, Difficulty difficulty) {
  final digits = number.toString().padLeft(4, '0').split('').map(int.parse).toList();
  final rules = _Rules.of(difficulty);
  final memo = <String, Map<String, _Node>>{};
  String? best;
  for (var split = 1; split <= 3; split++) {
    final left = _values(digits.sublist(0, split), rules, memo);
    final right = _values(digits.sublist(split), rules, memo);
    for (final entry in left.entries) {
      final r = right[entry.key];
      if (r == null) continue;
      final candidate = '${entry.value.expr}=${r.expr}';
      if (best == null || candidate.length < best.length) best = candidate;
    }
  }
  return best;
}

/// Divide uma expressão nos encaixes: antes do 1º dígito, entre cada par e
/// depois do último. Ex.: `5-4=|6-7|` → ['', '-', '=|', '-', '|'].
List<String> slotsOf(String expression) {
  final slots = <String>[''];
  var digitsSeen = 0;
  for (final ch in expression.split('')) {
    final isDigit = ch.codeUnitAt(0) >= 48 && ch.codeUnitAt(0) <= 57;
    if (isDigit) {
      digitsSeen++;
      if (digitsSeen <= 4) slots.add('');
    } else {
      slots[slots.length - 1] += ch;
    }
  }
  while (slots.length < 5) {
    slots.add('');
  }
  return slots;
}

class _Rules {
  const _Rules({
    required this.nonIntDiv,
    required this.sqrt,
    required this.cbrt,
    required this.fact,
    required this.pow,
    required this.floorCeil,
  });

  final bool nonIntDiv;
  final bool sqrt;
  final bool cbrt;
  final bool fact;
  final bool pow;
  final bool floorCeil;

  static _Rules of(Difficulty d) => switch (d) {
        Difficulty.easy => const _Rules(
            nonIntDiv: true, sqrt: true, cbrt: true, fact: true, pow: true, floorCeil: true),
        Difficulty.intermediate => const _Rules(
            nonIntDiv: false, sqrt: true, cbrt: true, fact: true, pow: true, floorCeil: false),
        Difficulty.advanced => const _Rules(
            nonIntDiv: false, sqrt: true, cbrt: false, fact: true, pow: false, floorCeil: false),
        Difficulty.hard => const _Rules(
            nonIntDiv: false, sqrt: false, cbrt: false, fact: false, pow: false, floorCeil: false),
      };
}

/// Precedência da expressão montada. Só [atom] pode ser usado sem parênteses
/// como base de potência, alvo de ! e de raiz, e depois de um "-" unário.
enum _Prec { neg, add, mul, post, atom }

class _Node {
  const _Node(this.value, this.expr, this.prec);
  final double value;
  final String expr;
  final _Prec prec;
}

// -0.0 e 0.0 precisam da mesma chave.
String _key(double v) => (v.abs() < 5e-10 ? 0.0 : v).toStringAsFixed(9);

void _offer(Map<String, _Node> out, _Node n) {
  if (!n.value.isFinite || n.value.abs() > 1e9) return;
  final k = _key(n.value);
  final cur = out[k];
  if (cur == null || n.expr.length < cur.expr.length) out[k] = n;
}

String _wrapIf(_Node n, bool cond) => cond ? '(${n.expr})' : n.expr;

Map<String, _Node> _values(List<int> digits, _Rules rules, Map<String, Map<String, _Node>> memo) {
  final memoKey = digits.join();
  final cached = memo[memoKey];
  if (cached != null) return cached;

  final out = <String, _Node>{};
  _offer(out, _Node(double.parse(digits.join()), digits.join(), _Prec.atom));

  for (var i = 1; i < digits.length; i++) {
    final lefts = _values(digits.sublist(0, i), rules, memo).values.toList();
    final rights = _values(digits.sublist(i), rules, memo).values.toList();
    for (final a in lefts) {
      for (final b in rights) {
        final aAdd = _wrapIf(a, a.prec == _Prec.neg);
        // + : só "-x" precisa de parênteses à direita.
        _offer(out, _Node(a.value + b.value, '$aAdd+${_wrapIf(b, b.prec == _Prec.neg)}', _Prec.add));
        // - : direita entre parênteses se for soma/subtração ou negativo.
        _offer(out, _Node(a.value - b.value,
            '$aAdd-${_wrapIf(b, b.prec.index <= _Prec.add.index)}', _Prec.add));
        final aMul = _wrapIf(a, a.prec.index <= _Prec.add.index);
        _offer(out, _Node(a.value * b.value,
            '$aMul×${_wrapIf(b, b.prec.index <= _Prec.add.index)}', _Prec.mul));
        if (b.value.abs() > 1e-12) {
          final q = a.value / b.value;
          final isInt = (q - q.roundToDouble()).abs() < 1e-9;
          if (rules.nonIntDiv || isInt) {
            _offer(out, _Node(rules.nonIntDiv ? q : q.roundToDouble(),
                '$aMul÷${_wrapIf(b, b.prec.index <= _Prec.mul.index)}', _Prec.mul));
          }
        }
        if (rules.pow) {
          final p = _safePow(a.value, b.value);
          if (p != null) {
            _offer(out, _Node(p,
                '${_wrapIf(a, a.prec != _Prec.atom)}**${_wrapIf(b, b.prec != _Prec.atom)}',
                _Prec.post));
          }
        }
      }
    }
  }

  // Uma passada de unários, como no gerador.
  for (final v in out.values.toList()) {
    final inner = _wrapIf(v, v.prec != _Prec.atom);
    _offer(out, _Node(-v.value, '-$inner', _Prec.neg));
    if (rules.sqrt && v.value >= 0) {
      _offer(out, _Node(math.sqrt(v.value), '√$inner', _Prec.post));
    }
    if (rules.cbrt) {
      final c = v.value == 0
          ? 0.0
          : math.pow(v.value.abs(), 1 / 3).toDouble() * (v.value < 0 ? -1 : 1);
      _offer(out, _Node(c, '∛$inner', _Prec.post));
    }
    if (rules.fact && v.value >= -1e-9 && _isInt(v.value) && v.value <= 12) {
      _offer(out, _Node(_factorial(v.value.round()), '$inner!', _Prec.post));
    }
    if (rules.floorCeil) {
      _offer(out, _Node(v.value.floorToDouble(), '⌊${v.expr}⌋', _Prec.atom));
      _offer(out, _Node(v.value.ceilToDouble(), '⌈${v.expr}⌉', _Prec.atom));
    }
  }

  memo[memoKey] = out;
  return out;
}

double? _safePow(double base, double exp) {
  if (!_isInt(exp)) return null;
  final e = exp.round();
  if (e.abs() > 8) return null;
  if (base == 0 && e <= 0) return null;
  if (base < 0 && e < 0) return null;
  if (base.abs() > 1e6 && e.abs() > 3) return null;
  var r = 1.0;
  for (var i = 0; i < e.abs(); i++) {
    r *= base;
    if (!r.isFinite || r.abs() > 1e12) return null;
  }
  return e < 0 ? 1 / r : r;
}

bool _isInt(double x) => (x - x.roundToDouble()).abs() < 1e-9;

double _factorial(int n) {
  var r = 1.0;
  for (var i = 2; i <= n; i++) {
    r *= i;
  }
  return r;
}
