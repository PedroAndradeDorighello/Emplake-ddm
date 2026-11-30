import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/game_mode.dart';
import '../providers/auth_provider.dart';
import '../providers/settings_provider.dart';
import 'solvable_by_difficulty.dart';

/// Dia do desafio em UTC ("20261130"): igual para todos os fusos.
String dailyKey([DateTime? now]) {
  final d = (now ?? DateTime.now()).toUtc();
  return '${d.year}${d.month.toString().padLeft(2, '0')}${d.day.toString().padLeft(2, '0')}';
}

/// Número do dia: escolhido de forma determinística entre os solúveis do nível.
int dailyNumber(String key) {
  final pool = solvableNumbersFor(kDailyDifficulty).toList()..sort();
  // Hash simples e estável (não depende de String.hashCode).
  var h = 2166136261;
  for (final c in key.codeUnits) {
    h = ((h ^ c) * 16777619) & 0x7fffffff;
  }
  return pool[h % pool.length];
}

class DailyEntry {
  const DailyEntry({required this.name, required this.seconds, required this.hints, this.isMe = false});

  final String name;
  final int seconds;
  final int hints;
  final bool isMe;
}

/// Resultado e ranking do desafio diário.
/// Firestore: daily/{dia}/results/{uid} = {name, seconds, hints, at}.
/// Convidado: só SharedPreferences (não entra no ranking).
class DailyService {
  DailyService(this._prefs, this._db, this._auth);

  final SharedPreferences _prefs;
  final FirebaseFirestore? _db;
  final AuthSession _auth;

  String _startKey(String day) => 'daily_start_$day';
  String _doneKey(String day) => 'daily_done_$day';

  /// Momento em que o jogador abriu o desafio hoje (recarregar não zera o tempo).
  DateTime startedAt(String day) {
    final saved = _prefs.getInt(_startKey(day));
    if (saved != null) return DateTime.fromMillisecondsSinceEpoch(saved);
    final now = DateTime.now();
    _prefs.setInt(_startKey(day), now.millisecondsSinceEpoch);
    return now;
  }

  /// Segundos do resultado de hoje, se já resolveu.
  int? localResult(String day) => _prefs.getInt(_doneKey(day));

  /// Nome público no ranking: primeiro nome da conta, sem e-mail.
  String get publicName {
    final first = _auth.displayName?.trim().split(RegExp(r'\s+')).first ?? '';
    if (first.isNotEmpty) return first.length > 20 ? first.substring(0, 20) : first;
    return 'Jogador ${_auth.uid.substring(0, 4).toUpperCase()}';
  }

  Future<void> submit(String day, int seconds, int hints) async {
    await _prefs.setInt(_doneKey(day), seconds);
    final db = _db;
    if (db == null || _auth.isGuest) return;
    try {
      await db.collection('daily').doc(day).collection('results').doc(_auth.uid).set({
        'name': publicName,
        'seconds': seconds,
        'hints': hints,
        'at': FieldValue.serverTimestamp(),
      }).timeout(const Duration(seconds: 4));
    } catch (_) {
      // Sem rede/permissão: o resultado fica local.
    }
  }

  Future<List<DailyEntry>> leaderboard(String day) async {
    final db = _db;
    if (db == null) return const [];
    final snap = await db
        .collection('daily')
        .doc(day)
        .collection('results')
        .orderBy('seconds')
        .limit(10)
        .get()
        .timeout(const Duration(seconds: 6));
    return [
      for (final d in snap.docs)
        DailyEntry(
          name: (d.data()['name'] as String?) ?? '?',
          seconds: (d.data()['seconds'] as num?)?.toInt() ?? 0,
          hints: (d.data()['hints'] as num?)?.toInt() ?? 0,
          isMe: d.id == _auth.uid,
        ),
    ];
  }
}

final dailyServiceProvider = Provider<DailyService>((ref) {
  final firebase = ref.watch(firebaseReadyProvider);
  return DailyService(
    ref.watch(sharedPrefsProvider),
    firebase ? FirebaseFirestore.instance : null,
    ref.watch(authProvider),
  );
});
