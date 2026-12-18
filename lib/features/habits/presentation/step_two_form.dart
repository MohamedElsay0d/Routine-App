import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/habits/presentation/widgets/frequency_card.dart';
import 'package:routine_app/features/habits/presentation/widgets/weekday_chip.dart';

enum HabitFrequency { daily, specificDays }

class StepTwoForm extends StatelessWidget {
  const StepTwoForm({
    super.key,
    required this.frequency,
    required this.onFrequencyChanged,
    required this.onWeekDayToggled,
    required this.weekDays,
  });

  final HabitFrequency frequency;
  final ValueChanged<HabitFrequency> onFrequencyChanged;
  final Set<int> weekDays;
  final ValueChanged<int> onWeekDayToggled;

  static const List<int> _weekdayOrder = <int>[
    DateTime.monday,
    DateTime.tuesday,
    DateTime.wednesday,
    DateTime.thursday,
    DateTime.friday,
    DateTime.saturday,
    DateTime.sunday,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final text = theme.textTheme;

    final weekdayLabels = <int, String>{
      DateTime.monday: l10n.weekdayMon,
      DateTime.tuesday: l10n.weekdayTue,
      DateTime.wednesday: l10n.weekdayWed,
      DateTime.thursday: l10n.weekdayThu,
      DateTime.friday: l10n.weekdayFri,
      DateTime.saturday: l10n.weekdaySat,
      DateTime.sunday: l10n.weekdaySun,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.space12,
      children: [
        FrequencyCard(
          label: l10n.frequencyDaily,
          selected: frequency == HabitFrequency.daily,
          onTap: () => onFrequencyChanged(HabitFrequency.daily),
        ),
        FrequencyCard(
          label: l10n.frequencySpecificDays,
          selected: frequency == HabitFrequency.specificDays,
          onTap: () => onFrequencyChanged(HabitFrequency.specificDays),
        ),

        if (frequency == HabitFrequency.specificDays)
          Padding(
            padding: const EdgeInsetsGeometry.only(top: AppSpacing.space12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.chooseDays, style: text.titleMedium),
                const SizedBox(height: AppSpacing.space12),
                Wrap(
                  spacing: AppSpacing.space8,
                  runSpacing: AppSpacing.space8,
                  children: [
                    for (final day in _weekdayOrder)
                      WeekdayChip(
                        label: weekdayLabels[day]!,
                        selected: weekDays.contains(day),
                        onTap: () => onWeekDayToggled(day),
                      ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}
