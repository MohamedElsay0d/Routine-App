import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_palette.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/stats/domain/stats_calculations.dart';
import 'package:routine_app/features/stats/presentation/widgets/weekly_bars_card.dart';

const double _cellRadius = 8;

class HeatmapCard extends StatelessWidget {
  const HeatmapCard({super.key, required this.days, required this.maxCount});

  final List<DayActivity> days;
  final int maxCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final palette = theme.extension<AppPalette>()!;
    final l10n = AppLocalizations.of(context);

    final colors = <Color>[
      scheme.surfaceContainerHighest,
      scheme.primaryContainer,
      palette.track,
      scheme.primary,
    ];

    final weeks = <List<DayActivity>>[
      for (var i = 0; i + 7 <= days.length; i += 7) days.sublist(i, i + 7),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space20),
        child: Column(
          children: <Widget>[
            Row(
              children: <Widget>[
                for (final weekday in <int>[
                  DateTime.monday,
                  DateTime.tuesday,
                  DateTime.wednesday,
                  DateTime.thursday,
                  DateTime.friday,
                  DateTime.saturday,
                  DateTime.sunday,
                ])
                  Expanded(
                    child: Text(
                      weekdayInitial(l10n, weekday),
                      textAlign: TextAlign.center,
                      style: text.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.space12),
            for (var row = 0; row < weeks.length; row++) ...<Widget>[
              Row(
                children: <Widget>[
                  for (final day in weeks[row])
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.space8,
                        ),
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: Container(
                            decoration: BoxDecoration(
                              color: colors[heatLevel(day.count, maxCount)],
                              borderRadius: BorderRadius.circular(_cellRadius),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              if (row < weeks.length - 1)
                const SizedBox(height: AppSpacing.space12),
            ],
            const SizedBox(height: AppSpacing.space16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  l10n.heatmapLess,
                  style: text.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                for (final color in colors)
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                Text(
                  l10n.heatmapMore,
                  style: text.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}