import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';
import 'package:routine_app/features/habits/domain/habit_month_progress.dart';

class MonthCalendarCard extends StatelessWidget {
  const MonthCalendarCard({
    super.key,
    required this.habit,
    required this.today,
    required this.completedDateKeys,
  });

  final HabitModel habit;
  final DateTime today;
  final Set<String> completedDateKeys;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();

    final todayDay = dateOnly(today);
    final daysInMonth = DateTime(todayDay.year, todayDay.month + 1, 0).day;
    final percent = monthCompletionPercent(
      habit: habit,
      completedDateKeys: completedDateKeys,
      today: todayDay,
    );

    final cells = <int?>[
      for (var day = 1; day <= daysInMonth; day++) day,
    ];
    while (cells.length % 7 != 0) {
      cells.add(null);
    }
    final weeks = <List<int?>>[
      for (var i = 0; i < cells.length; i += 7) cells.sublist(i, i + 7),
    ];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.space16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: AppRadius.cardBorder,
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Text(
                  DateFormat.yMMMM(locale).format(todayDay),
                  style: text.titleMedium,
                ),
              ),
              Text(
                l10n.percentCompleted(percent),
                style: text.labelMedium?.copyWith(color: scheme.primary),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.space4),
          for (final week in weeks)
            Row(
              children: [
                for (final day in week)
                  Expanded(
                    child: _DayCell(
                      day: day,
                      completed:
                          day != null &&
                          completedDateKeys.contains(
                            dateKey(
                              DateTime(todayDay.year, todayDay.month, day),
                            ),
                          ),
                      isToday: day == todayDay.day,
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.completed,
    required this.isToday,
  });

  final int? day;
  final bool completed;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final day = this.day;

    final Color color;
    if (day == null) {
      color = scheme.onSurfaceVariant.withValues(alpha: 0.4);
    } else if (isToday) {
      color = scheme.primary;
    } else {
      color = scheme.onSurfaceVariant;
    }

    return SizedBox(
      height: 32,
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: day != null && completed ? scheme.primaryContainer : null,
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          child: Text(
            day?.toString() ?? '-',
            style: text.labelMedium?.copyWith(
              color: color,
              fontWeight: day != null && isToday ? FontWeight.w700 : null,
            ),
          ),
        ),
      ),
    );
  }
}