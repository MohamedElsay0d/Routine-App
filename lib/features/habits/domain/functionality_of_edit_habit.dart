import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/habits/presentation/habit_form_view_model.dart';
import 'package:routine_app/features/habits/presentation/step_two_form.dart';
import 'package:routine_app/features/habits/presentation/widgets/frequency_sheet.dart';
import 'package:routine_app/features/today/presentation/today_view_model.dart';

String frequencySummary(AppLocalizations l10n, HabitFormViewModel vm) {
  if (vm.frequency == HabitFrequency.daily) return l10n.frequencyDaily;
  final labels = weekdayLabels(l10n);
  final days = <String>[
    for (final day in weekdayOrder)
      if (vm.weekDays.contains(day)) labels[day]!,
  ];
  return days.isEmpty ? l10n.frequencySpecificDays : days.join(', ');
}

class FrequencyField extends StatelessWidget {
  const FrequencyField({super.key, required this.value, required this.onTap});

  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;

    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.button),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 56,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodyLarge?.copyWith(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.space8),
                Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> pickReminderTime(
  BuildContext context,
  HabitFormViewModel vm,
) async {
  final TimeOfDay? picked = await showTimePicker(
    context: context,
    initialTime: vm.reminderTime,
  );
  if (picked != null) vm.setReminderTime(picked);
}

Future<void> pickStartDate(BuildContext context, HabitFormViewModel vm) async {
  final DateTime today = dateOnly(DateTime.now());
  final DateTime? picked = await showDatePicker(
    context: context,
    initialDate: vm.startDate,
    firstDate: DateTime(2000),
    lastDate: DateTime(today.year + 3, today.month, today.day),
  );
  if (picked != null) vm.setStartDate(picked);
}

Future<void> onSave(BuildContext context, HabitFormViewModel vm) async {
  final l10n = AppLocalizations.of(context);
  final error = vm.validate();
  if (error != null) {
    final message = switch (error) {
      HabitFormError.nameRequired => l10n.habitNameRequired,
      HabitFormError.noDaySelected => l10n.chooseAtLeastOneDay,
    };
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
    return;
  }

  await context.read<TodayViewModel>().updateHabit(vm.build());
  if (!context.mounted) return;
  context.pop();
}
