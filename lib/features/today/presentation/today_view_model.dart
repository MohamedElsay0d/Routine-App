import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/habits/data/habit_repo.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';

class TodayViewModel extends ChangeNotifier {
  TodayViewModel(this._repo, {DateTime? today})
    : _today = dateOnly(today ?? DateTime.now()) {
    _habits = _repo.getHabits();
    _completedIds = _repo.completedIdsOn(_today);
  }

  final HabitRepo _repo;
  final DateTime _today;
  List<HabitModel> _habits = const <HabitModel>[];
  Set<String> _completedIds = <String>{};
  DateTime get today => _today;

  List<HabitModel> get habits => _habits;
  Set<String> get completedIds => _completedIds;

  List<HabitModel> get todayHabits =>
      _habits.where((habit) => habit.isScheduledOn(_today)).toList();

  bool isCompleted(String habitId) => _completedIds.contains(habitId);

  int get completeCountToday =>
      todayHabits.where((habit) => isCompleted(habit.id)).length;

  int get remainingCountToday => todayHabits.length - completeCountToday;

  bool get allDoneToday => todayHabits.isNotEmpty && remainingCountToday == 0;

  Future<void> toggleHabit(String habitId) async {
    final completed = !isCompleted(habitId);

    await _repo.setCompleted(
      habitId: habitId,
      date: _today,
      completed: completed,
    );

    _completedIds = _repo.completedIdsOn(_today);
    notifyListeners();
  }

  Future<void> addHabit(HabitModel habit) async {
    await _repo.addHabit(habit);
    _habits = _repo.getHabits();
    notifyListeners();
  }

  HabitModel? habitById(String id) {
    for (final habit in _habits) {
      if (habit.id == id) return habit;
    }
    return null;
  }

  Set<String> completedDateKeysFor(String habitId) {
    return _repo.completedDatesFor(habitId).map(dateKey).toSet();
  }

  Future<void> updateHabit(HabitModel habit) async {
    await _repo.updateHabit(habit);
    _habits = _repo.getHabits();
    notifyListeners();
  }

  Future<void> deleteHabit(String habitId) async {
    await _repo.deleteHabit(habitId);
    _habits = _repo.getHabits();
    _completedIds = _repo.completedIdsOn(_today);
    notifyListeners();
  }

  Map<DateTime, int> get completionCountsByDate =>
      _repo.completionCountsByDate();

  int get totalCheckIns => _repo.totalCheckIns;
}
