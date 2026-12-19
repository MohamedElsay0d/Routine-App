import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';

int monthCompletionPercent({
  required HabitModel habit,
  required Set<String> completedDateKeys,
  required DateTime today,
}) {
  final todayDay = dateOnly(today);
  var day = DateTime(todayDay.year, todayDay.month);
  var scheduled = 0;
  var completed = 0;

  while (!day.isAfter(todayDay)) {
    if (habit.isScheduledOn(day)) {
      scheduled++;
      if (completedDateKeys.contains(dateKey(day))) {
        completed++;
      }
    }
    day = DateTime(day.year, day.month, day.day + 1);
  }

  if (scheduled == 0) return 0;
  return (completed * 100 / scheduled).round();
}