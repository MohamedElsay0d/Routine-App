import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/core/utils/date_key.dart';

class WeekStrip extends StatelessWidget {
  const WeekStrip({
    super.key,
    required this.today,
    required this.completedDateKeys,
  });
  final DateTime today;
  final Set<String> completedDateKeys;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final todayDay = dateOnly(today);
    final days = [
      for (var offset = 6; offset >= 0; offset--)
        DateTime(todayDay.year, todayDay.month, todayDay.day - offset),
    ];
    return Row(
      children: [
        for(final day in days)
        Expanded(child:_DayColumn(
              initial: _weekdayInitial(l10n, day.weekday),
              completed: completedDateKeys.contains(dateKey(day)),
            ),
          ),
      ],
    );
  }
}

String _weekdayInitial(AppLocalizations l10n, int weekday) {
  return switch (weekday) {
    DateTime.monday => l10n.weekdayInitialMon,
    DateTime.tuesday => l10n.weekdayInitialTue,
    DateTime.wednesday => l10n.weekdayInitialWed,
    DateTime.thursday => l10n.weekdayInitialThu,
    DateTime.friday => l10n.weekdayInitialFri,
    DateTime.saturday => l10n.weekdayInitialSat,
    _ => l10n.weekdayInitialSun,
  };
}

class _DayColumn extends StatelessWidget {
  const _DayColumn({required this.initial, required this.completed});

  final String initial;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          initial,
          style: text.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.space4),
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: completed
                ? scheme.primaryContainer
                : scheme.surfaceContainerHighest,
          ),
          child: completed
              ? Icon(Icons.check, size: 16, color: scheme.primary)
              : null,
        ),
      ],
    );
  }
}
