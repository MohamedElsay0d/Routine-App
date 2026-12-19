import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';

int currentStreak({
  required HabitModel habit,
  required Set<String> completedDateKeys,
  required DateTime today,
}) {
  final todayDay = dateOnly(today);
  final startDay = dateOnly(habit.createdAt);
  var day = todayDay;
  var streak = 0;

  while (!day.isBefore(startDay)) {
    if (habit.isScheduledOn(day)) {
      if (completedDateKeys.contains(dateKey(day))) {
        streak++;
      } else if (!day.isAtSameMomentAs(todayDay)) {
        break;
      }
    }
    day = DateTime(day.year, day.month, day.day - 1);
  }
  return streak;
}
