import 'dart:convert';

import 'package:hive_ce/hive_ce.dart';
import 'package:routine_app/core/storage/app_storage.dart';
import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';

class HabitRepo {
  HabitRepo({Box<String>? habitsBox, Box<String>? logsBox})
    : _habitsBox = habitsBox ?? Hive.box<String>(AppStorage.habitsBoxName),
      _habitsLogsBox = logsBox ?? Hive.box<String>(AppStorage.habitLogsBox);

  final Box<String> _habitsBox;
  final Box<String> _habitsLogsBox;

  List<HabitModel> getHabits() {
    return _habitsBox.values
        .map(
          (toElement) => HabitModel.fromJson(
            jsonDecode(toElement) as Map<String, dynamic>,
          ),
        )
        .toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  Future<void> addHabit(HabitModel habit) async {
    await _habitsBox.put(habit.id, jsonEncode(habit.toJson()));
  }

  Future<void> deleteHabit(String habitId) async {
    await _habitsBox.delete(habitId);
    for (final key in _habitsLogsBox.keys.cast<String>().toList()) {
      final ids = _completedIds(_habitsLogsBox.get(key));
      if (!ids.remove(habitId)) continue;

      if (ids.isEmpty) {
        await _habitsLogsBox.delete(key);
      } else {
        await _habitsLogsBox.put(key, jsonEncode(ids.toList()..sort()));
      }
    }
  }

  Set<String> completedIdsOn(DateTime date) {
    return _completedIds(_habitsLogsBox.get(dateKey(date)));
  }

  Set<String> _completedIds(String? raw) {
    if (raw == null || raw.isEmpty) return <String>{};
    return (jsonDecode(raw) as List<dynamic>).cast<String>().toSet();
  }

  bool isCompleted({required String habitId, required DateTime date}) {
    return completedIdsOn(date).contains(habitId);
  }

  Future<void> setCompleted({
    required String habitId,
    required DateTime date,
    required bool completed,
  }) async {
    final key = dateKey(date);
    final ids = _completedIds(_habitsLogsBox.get(key));

    if (completed) {
      ids.add(habitId);
    } else {
      ids.remove(habitId);
    }

    if (ids.isEmpty) {
      await _habitsLogsBox.delete(key);
    } else {
      await _habitsLogsBox.put(key, jsonEncode(ids.toList()..sort()));
    }
  }

  List<DateTime> completedDatesFor(String habitId) {
    final dates = <DateTime>[];

    for (final key in _habitsLogsBox.keys.cast<String>()) {
      final ids = _completedIds(_habitsLogsBox.get(key));
      if (ids.contains(habitId)) {
        dates.add(dateFromKey(key));
      }
    }

    dates.sort();
    return dates;
  }

  Map<DateTime, int> completionCountsByDate() {
    final counts = <DateTime, int>{};

    for (final key in _habitsLogsBox.keys.cast<String>()) {
      final ids = _completedIds(_habitsLogsBox.get(key));
      if (ids.isNotEmpty) {
        counts[dateFromKey(key)] = ids.length;
      }
    }

    return counts;
  }

  int get totalCheckIns {
    var total = 0;
    for (final raw in _habitsLogsBox.values) {
      total += _completedIds(raw).length;
    }
    return total;
  }

  Future<void> updateHabit(HabitModel habit) async {
    await _habitsBox.put(habit.id, jsonEncode(habit.toJson()));
  }
}
