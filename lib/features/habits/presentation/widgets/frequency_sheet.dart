import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/habits/presentation/habit_form_view_model.dart';
import 'package:routine_app/features/habits/presentation/step_two_form.dart';
import 'package:routine_app/features/habits/presentation/widgets/frequency_card.dart';
import 'package:routine_app/features/habits/presentation/widgets/weekday_chip.dart';

const List<int> weekdayOrder = <int>[
  DateTime.monday,
  DateTime.tuesday,
  DateTime.wednesday,
  DateTime.thursday,
  DateTime.friday,
  DateTime.saturday,
  DateTime.sunday,
];

Map<int, String> weekdayLabels(AppLocalizations l10n) => <int, String>{
  DateTime.monday: l10n.weekdayMon,
  DateTime.tuesday: l10n.weekdayTue,
  DateTime.wednesday: l10n.weekdayWed,
  DateTime.thursday: l10n.weekdayThu,
  DateTime.friday: l10n.weekdayFri,
  DateTime.saturday: l10n.weekdaySat,
  DateTime.sunday: l10n.weekdaySun,
};

Future<void> showFrequencySheet(
  BuildContext context,
  HabitFormViewModel vm,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _FrequencySheet(vm: vm),
  );
}

class _FrequencySheet extends StatefulWidget {
  const _FrequencySheet({required this.vm});

  final HabitFormViewModel vm;

  @override
  State<_FrequencySheet> createState() => _FrequencySheetState();
}

class _FrequencySheetState extends State<_FrequencySheet> {
  @override
  Widget build(BuildContext context) {
    final vm = widget.vm;
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);
    final labels = weekdayLabels(l10n);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.space20,
          0,
          AppSpacing.space20,
          AppSpacing.space24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.frequency, style: text.headlineSmall),
            const SizedBox(height: AppSpacing.space16),
            FrequencyCard(
              label: l10n.frequencyDaily,
              selected: vm.frequency == HabitFrequency.daily,
              onTap: () => setState(
                () => vm.setFrequency(HabitFrequency.daily),
              ),
            ),
            const SizedBox(height: AppSpacing.space12),
            FrequencyCard(
              label: l10n.frequencySpecificDays,
              selected: vm.frequency == HabitFrequency.specificDays,
              onTap: () => setState(
                () => vm.setFrequency(HabitFrequency.specificDays),
              ),
            ),
            if (vm.frequency == HabitFrequency.specificDays) ...[
              const SizedBox(height: AppSpacing.space20),
              Text(l10n.chooseDays, style: text.titleMedium),
              const SizedBox(height: AppSpacing.space12),
              Wrap(
                spacing: AppSpacing.space8,
                runSpacing: AppSpacing.space8,
                children: [
                  for (final day in weekdayOrder)
                    WeekdayChip(
                      label: labels[day]!,
                      selected: vm.weekDays.contains(day),
                      onTap: () => setState(() => vm.toggleDay(day)),
                    ),
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.space24),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.done),
            ),
          ],
        ),
      ),
    );
  }
}