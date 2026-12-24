import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_palette.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/stats/domain/stats_calculations.dart';

const double _barWidth = 28;
const double _barHeight = 108;
const double _barRadius = 8;

class WeeklyBarsCard extends StatelessWidget {
  const WeeklyBarsCard({
    super.key,
    required this.days,
    required this.maxCount,
  });

  final List<DayActivity> days;
  final int maxCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.last7Days, style: text.titleLarge),
            const SizedBox(height: AppSpacing.space4),
            Text(
              l10n.dailyHabitsCompleted,
              style: text.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.space20),
            Row(
              children: [
                for (final day in days)
                  Expanded(
                    child: _DayBar(day: day, maxCount: maxCount),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DayBar extends StatelessWidget {
  const _DayBar({required this.day, required this.maxCount});

  final DayActivity day;
  final int maxCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final palette = theme.extension<AppPalette>()!;
    final l10n = AppLocalizations.of(context);

    final ratio = maxCount <= 0 ? 0.0 : day.count / maxCount;

    return Column(
      children: <Widget>[
        Container(
          width: _barWidth,
          height: _barHeight,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(_barRadius),
          ),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: _barWidth,
              height: _barHeight * ratio,
              decoration: BoxDecoration(
                color: day.isToday ? scheme.primary : palette.track,
                borderRadius: BorderRadius.circular(_barRadius),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.space8),
        Text(
          _weekdayInitial(l10n, day.date.weekday),
          style: text.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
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