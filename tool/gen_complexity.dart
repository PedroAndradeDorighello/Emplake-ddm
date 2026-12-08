import 'dart:io';

import 'package:emplake/models/difficulty.dart';
import 'package:emplake/services/expression_evaluator.dart';

/// Gera lib/services/number_complexity_table.dart a partir do arquivo do professor
/// (tool/data/allSolutions-9676-rank.txt, da pasta "Emplake-data" do AVA).
///
/// Cada linha: "número: fórmula : complexidade". Só a complexidade de cada
/// número 1000–9999 vai para o app; as fórmulas (respostas) não.
///
/// Uso:  dart run tool/gen_complexity.dart
void main() {
  final src = File('tool/data/allSolutions-9676-rank.txt');
  final line = RegExp(r'^(\d{4}):\s*(.*?)\s*:\s*(\d+)\s*$');
  final ranks = <int, int>{};
  // Números cuja fórmula ótima não vale no nosso avaliador (ex.: 3**1**0, que o
  // professor lê da esquerda para a direita): ficam fora do modo "Melhor solução".
  final mismatch = <int>[];
  for (final l in src.readAsLinesSync()) {
    final m = line.firstMatch(l.trim());
    if (m == null) continue;
    final n = int.parse(m.group(1)!);
    ranks[n] = int.parse(m.group(3)!);
    if (n < 1000) continue;
    final ui = m
        .group(2)!
        .replaceAll('sqrt2 ', '√')
        .replaceAll('sqrt3 ', '∛')
        .replaceAll('**', '^^')
        .replaceAll('*', '×')
        .replaceAll('^^', '**')
        .replaceAll('/', '÷')
        .replaceAll(' ', '');
    final r = evaluateExpression(ui, Difficulty.intermediate);
    if (!(r.isOk && r.equal)) mismatch.add(n);
  }

  // Um caractere por número 1000–9999: '@' = fora da lista, 'A' = 1, 'B' = 2…
  final b = StringBuffer();
  for (var n = 1000; n <= 9999; n++) {
    b.writeCharCode(64 + (ranks[n] ?? 0));
  }

  final out = StringBuffer()
    ..writeln('// GERADO por tool/gen_complexity.dart — não edite à mão.')
    ..writeln('// Fonte: allSolutions-9676-rank.txt (Emplake-data, prof. Walter Carnielli).')
    ..writeln()
    ..writeln('/// Complexidade de cada número 1000–9999 (um caractere por número):')
    ..writeln("/// '@' = fora da lista do professor; 'A' = 1, 'B' = 2, …")
    ..writeln("const String kComplexityTable = '$b';")
    ..writeln()
    ..writeln('/// Fórmula ótima do professor não vale no nosso avaliador (convenções')
    ..writeln('/// diferentes, ex.: 3**1**0): fora do modo "Melhor solução".')
    ..writeln('const Set<int> kOptimalMismatch = {${mismatch.join(', ')}};');
  File('lib/services/number_complexity_table.dart').writeAsStringSync(out.toString());

  final counts = <int, int>{};
  for (final c in ranks.values) {
    counts[c] = (counts[c] ?? 0) + 1;
  }
  stdout.writeln('fora do modo melhor solução: ${mismatch.length} (${mismatch.join(' ')})');
  stdout.writeln('${ranks.length} números lidos; por complexidade: '
      '${(counts.keys.toList()..sort()).map((k) => '$k:${counts[k]}').join(' ')}');
}
