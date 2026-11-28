import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'reminder.dart';

/// Reminder disimpan lokal di HP (per akun), tidak menyentuh Firebase.
final remindersProvider = AsyncNotifierProvider.autoDispose<RemindersNotifier, List<Reminder>>(
  RemindersNotifier.new,
);

class RemindersNotifier extends AsyncNotifier<List<Reminder>> {
  final _store = SharedPreferencesAsync();
  String get _key => 'fiday_reminders_${FirebaseAuth.instance.currentUser?.uid ?? 'guest'}';

  @override
  Future<List<Reminder>> build() async {
    final raw = await _store.getString(_key);
    if (raw == null || raw.isEmpty) return <Reminder>[];
    try {
      final list = jsonDecode(raw) as List;
      return [for (final e in list) Reminder.fromJson(Map<String, dynamic>.from(e as Map))];
    } catch (_) {
      return <Reminder>[];
    }
  }

  Future<void> _save(List<Reminder> items) async {
    state = AsyncData(items);
    try {
      await _store.setString(_key, jsonEncode([for (final r in items) r.toJson()]));
    } catch (_) {
      // Tetap tampil di layar walau gagal menyimpan.
    }
  }

  Future<void> add({
    required String title,
    required String date,
    required int colorIndex,
    int? minutes,
  }) async {
    final current = await future;
    await _save([
      ...current,
      Reminder(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title.trim(),
        date: date,
        colorIndex: colorIndex,
        minutes: minutes,
      ),
    ]);
  }

  Future<void> toggle(String id) async {
    final current = await future;
    await _save([for (final r in current) r.id == id ? r.copyWith(done: !r.done) : r]);
  }

  Future<void> remove(String id) async {
    final current = await future;
    await _save([for (final r in current) if (r.id != id) r]);
  }
}

/// Reminder pada satu hari: yang belum selesai di atas, lalu urut jam.
List<Reminder> remindersForDay(List<Reminder> all, String key) {
  final list = all.where((r) => r.date == key).toList();
  list.sort((a, b) {
    if (a.done != b.done) return a.done ? 1 : -1;
    final am = a.minutes ?? (1 << 20);
    final bm = b.minutes ?? (1 << 20);
    if (am != bm) return am.compareTo(bm);
    return a.id.compareTo(b.id);
  });
  return list;
}
