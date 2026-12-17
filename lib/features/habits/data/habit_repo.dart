import 'dart:convert';

import 'package:hive_ce/hive_ce.dart';
import 'package:routine_app/core/storage/app_storage.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';

class HabitRepo {
  HabitRepo({Box<String>? habitsBox})
    : _habitBox = habitsBox ?? Hive.box<String>(AppStorage.habitsBoxName);

  final Box<String> _habitBox;

  List<HabitModel> getHabits() {
    return _habitBox.values
        .map(
          (toElement) => HabitModel.fromJson(
            jsonDecode(toElement) as Map<String, dynamic>,
          ),
        )
        .toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  Future<void> addHabit(HabitModel habit) async {
    await _habitBox.put(habit.id, jsonEncode(habit.toJson()));
  }

  Future<void> deleteHabit(String habitId) async {
    await _habitBox.delete(habitId);
  }
}
