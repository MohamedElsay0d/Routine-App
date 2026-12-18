import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';
import 'package:routine_app/features/habits/presentation/step_two_form.dart';

enum AddHabitError { nameRequired, noDaySelected }

class AddhabitViewModel extends ChangeNotifier {
  static const int totalSteps = 3;
  static const Set<int> _allDays = {1, 2, 3, 4, 5, 6, 7};

  final nameController = TextEditingController();
  int step = 0;
  HabitIcon icon = HabitIcon.leaf;
  int accentIndex = 0;
  HabitFrequency frequency = HabitFrequency.daily;
  final Set<int> weekDays = {
    DateTime.monday,
    DateTime.wednesday,
    DateTime.friday,
  };
  bool reminderEnabled = true;
  TimeOfDay reminderTime = const TimeOfDay(hour: 19, minute: 30);
  DateTime startDate = dateOnly(DateTime.now());
  bool get isLastStep => step == totalSteps - 1;

  void _update(VoidCallback fn) {
    fn();
    notifyListeners();
  }

  void setIcon(HabitIcon v) => _update(() => icon = v);
  void setAccent(int v) => _update(() => accentIndex = v);
  void setFrequency(HabitFrequency v) => _update(() => frequency = v);
  void setReminderEnabled(bool v) => _update(() => reminderEnabled = v);
  void setReminderTime(TimeOfDay v) => _update(() => reminderTime = v);
  void setStartDate(DateTime v) => _update(() => startDate = dateOnly(v));
  void toggleDay(int d) => _update(() {
    if (!weekDays.remove(d)) weekDays.add(d);
  });

  AddHabitError? validateStep() {
    if (step == 0 && nameController.text.trim().isEmpty) {
      return AddHabitError.nameRequired;
    }
    if (step == 1 &&
        frequency == HabitFrequency.specificDays &&
        weekDays.isEmpty) {
      return AddHabitError.noDaySelected;
    }
    return null;
  }

  bool back() {
    if (step == 0) return false;
    _update(() => step--);
    return true;
  }

  void next() => _update(() => step++);

  HabitModel build() => HabitModel(
    id: DateTime.now().microsecondsSinceEpoch.toString(),
    title: nameController.text.trim(),
    icon: icon,
    accentIndex: accentIndex,
    weekDays: frequency == HabitFrequency.daily ? _allDays : {...weekDays},
    createdAt: startDate,
    reminderMinutes: reminderEnabled
        ? reminderTime.hour * 60 + reminderTime.minute
        : null,
  );

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }
}
