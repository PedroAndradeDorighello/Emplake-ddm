import 'dart:io';

/// Gera lib/services/number_complexity.dart a partir do arquivo do professor
/// (tool/data/allSolutions-9676-rank.txt, da pasta "Emplake-data" do AVA).
///
/// Cada linha: "número: fórmula : complexidade". Só a complexidade de cada
/// número 1000–9999 vai para o app; as fórmulas (respostas) não.
///
/// Uso:  dart run tool/gen_complexity.dart
void main() {
  final src = File('tool/data/allSolutions-9676-rank.txt');
  final line = RegExp(r'^(\d{4}):.*:\s*(\d+)\s*$');
  final ranks = <int, int>{};
  for (final l in src.readAsLinesSync()) {
    final m = line.firstMatch(l.trim());
    if (m == null) continue;
    ranks[int.parse(m.group(1)!)] = int.parse(m.group(2)!);
  }

  // Um caractere por número 1000–9999: '@' = fora da lista, 'A' = 1, 'B' = 2…
  final b = StringBuffer();
  for (var n = 1000; n <= 9999; n++) {
    final c = ranks[n];
    b.writeCharCode(64 + (c ?? 0));
  }

  final out = StringBuffer()
    ..writeln('// GERADO por tool/gen_complexity.dart — não edite à mão.')
    ..writeln('// Fonte: allSolutions-9676-rank.txt (Emplake-data, prof. Walter Carnielli).')
    ..writeln()
    ..writeln('/// Complexidade de cada número 1000–9999 (um caractere por número):')
    ..writeln("/// '@' = fora da lista do professor; 'A' = 1, 'B' = 2, …")
    ..writeln("const String kComplexityTable = '$b';");
  File('lib/services/number_complexity_table.dart').writeAsStringSync(out.toString());

  final counts = <int, int>{};
  for (final c in ranks.values) {
    counts[c] = (counts[c] ?? 0) + 1;
  }
  stdout.writeln('${ranks.length} números lidos; por complexidade: '
      '${(counts.keys.toList()..sort()).map((k) => '$k:${counts[k]}').join(' ')}');
}
