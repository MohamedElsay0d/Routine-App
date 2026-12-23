import 'package:flutter/material.dart';
import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';
import 'package:routine_app/features/habits/presentation/step_two_form.dart';

enum HabitFormError { nameRequired, noDaySelected }

class HabitFormViewModel extends ChangeNotifier {
  HabitFormViewModel({HabitModel? original})
    : _original = original,
      nameController = TextEditingController(text: original?.title ?? ''),
      icon = original?.icon ?? HabitIcon.leaf,
      accentIndex = original?.accentIndex ?? 0,
      frequency = original == null || original.weekDays.length == 7
          ? HabitFrequency.daily
          : HabitFrequency.specificDays,
      weekDays = original == null || original.weekDays.length == 7
          ? {..._defaultWeekDays}
          : {...original.weekDays},
      reminderEnabled = original == null || original.reminderMinutes != null,
      reminderTime = _timeFromMinutes(original?.reminderMinutes),
      startDate = original == null
          ? dateOnly(DateTime.now())
          : dateOnly(original.createdAt.toLocal());

  static const int totalSteps = 3;
  static const Set<int> _allDays = {1, 2, 3, 4, 5, 6, 7};
  static const Set<int> _defaultWeekDays = {
    DateTime.monday,
    DateTime.wednesday,
    DateTime.friday,
  };
  static const TimeOfDay _defaultReminderTime = TimeOfDay(hour: 19, minute: 30);

  final HabitModel? _original;
  final TextEditingController nameController;
  int step = 0;
  HabitIcon icon;
  int accentIndex;
  HabitFrequency frequency;
  final Set<int> weekDays;
  bool reminderEnabled;
  TimeOfDay reminderTime;
  DateTime startDate;
  bool get isLastStep => step == totalSteps - 1;

  static TimeOfDay _timeFromMinutes(int? minutes) {
    if (minutes == null) return _defaultReminderTime;
    return TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60);
  }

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

  HabitFormError? validate() {
    if (nameController.text.trim().isEmpty) {
      return HabitFormError.nameRequired;
    }
    if (frequency == HabitFrequency.specificDays && weekDays.isEmpty) {
      return HabitFormError.noDaySelected;
    }
    return null;
  }

  HabitFormError? validateStep() {
    if (step == 0 && nameController.text.trim().isEmpty) {
      return HabitFormError.nameRequired;
    }
    if (step == 1 &&
        frequency == HabitFrequency.specificDays &&
        weekDays.isEmpty) {
      return HabitFormError.noDaySelected;
    }
    return null;
  }

  bool back() {
    if (step == 0) return false;
    _update(() => step--);
    return true;
  }

  void next() => _update(() => step++);

  HabitModel build() {
    final title = nameController.text.trim();
    final selectedDays = frequency == HabitFrequency.daily
        ? _allDays
        : {...weekDays};
    final reminderMinutes = reminderEnabled
        ? reminderTime.hour * 60 + reminderTime.minute
        : null;

    final original = _original;
    if (original == null) {
      return HabitModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        icon: icon,
        accentIndex: accentIndex,
        weekDays: selectedDays,
        createdAt: startDate,
        reminderMinutes: reminderMinutes,
      );
    }

    return original.copyWith(
      title: title,
      icon: icon,
      accentIndex: accentIndex,
      weekDays: selectedDays,
      reminderMinutes: reminderMinutes,
      createdAt: startDate,
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }
}