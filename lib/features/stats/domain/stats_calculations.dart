import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';
import 'package:routine_app/features/habits/domain/habit_streak.dart';

class DayActivity {
  const DayActivity({
    required this.date,
    required this.count,
    required this.isToday,
  });

  final DateTime date;
  final int count;
  final bool isToday;
}

List<DayActivity> lastSevenDays({
  required DateTime today,
  required Map<DateTime, int> countsByDate,
}) {
  final todayDay = dateOnly(today);
  return [
    for (var offset = 6; offset >= 0; offset--)
      () {
        final day = DateTime(
          todayDay.year,
          todayDay.month,
          todayDay.day - offset,
        );
        return DayActivity(
          date: day,
          count: countsByDate[day] ?? 0,
          isToday: offset == 0,
        );
      }(),
  ];
}

int weeklyCompletionPercent({
  required List<HabitModel> habits,
  required Map<DateTime, int> countsByDate,
  required DateTime today,
}) {
  final todayDay = dateOnly(today);
  var scheduled = 0;
  var completed = 0;

  for (var offset = 6; offset >= 0; offset--) {
    final day = DateTime(todayDay.year, todayDay.month, todayDay.day - offset);
    for (final habit in habits) {
      if (habit.isScheduledOn(day)) scheduled++;
    }
    completed += countsByDate[day] ?? 0;
  }

  if (scheduled == 0) return 0;
  final percent = (completed * 100 / scheduled).round();
  return percent > 100 ? 100 : percent;
}

int bestStreak({
  required List<HabitModel> habits,
  required Set<String> Function(String habitId) completedDateKeysFor,
  required DateTime today,
}) {
  var best = 0;
  for (final habit in habits) {
    final streak = currentStreak(
      habit: habit,
      completedDateKeys: completedDateKeysFor(habit.id),
      today: today,
    );
    if (streak > best) best = streak;
  }
  return best;
}

List<DayActivity> lastFiveWeeks({
  required DateTime today,
  required Map<DateTime, int> countsByDate,
}) {
  final todayDay = dateOnly(today);
  final monday = DateTime(
    todayDay.year,
    todayDay.month,
    todayDay.day - (todayDay.weekday - DateTime.monday),
  );
  final start = DateTime(monday.year, monday.month, monday.day - 28);

  return [
    for (var offset = 0; offset < 35; offset++)
      () {
        final day = DateTime(start.year, start.month, start.day + offset);
        return DayActivity(
          date: day,
          count: countsByDate[day] ?? 0,
          isToday: day.isAtSameMomentAs(todayDay),
        );
      }(),
  ];
}

int heatLevel(int count, int maxCount) {
  if (count <= 0 || maxCount <= 0) return 0;
  final level = (count * 3 + maxCount - 1) ~/ maxCount;
  if (level < 1) return 1;
  if (level > 3) return 3;
  return level;
}

int maxDayCount(Iterable<DayActivity> days) {
  var max = 0;
  for (final day in days) {
    if (day.count > max) max = day.count;
  }
  return max;
}
