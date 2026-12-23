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
import 'package:routine_app/features/habits/presentation/widgets/habit_reminder_card.dart';
import 'package:routine_app/features/today/presentation/today_view_model.dart';

class EditHabitScreen extends StatelessWidget {
  const EditHabitScreen({super.key, required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context) {
    final habit = context.read<TodayViewModel>().habitById(habitId);
    if (habit == null) return const Scaffold(body: SizedBox.shrink());

    return ChangeNotifierProvider(
      create: (_) => HabitFormViewModel(original: habit),
      child: const _EditHabitView(),
    );
  }
}

class _EditHabitView extends StatelessWidget {
  const _EditHabitView();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HabitFormViewModel>();
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(l10n.habitDetails),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.space20,
                  AppSpacing.space20,
                  AppSpacing.space20,
                  AppSpacing.space24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.habitSettings,
                      style: text.labelSmall?.copyWith(color: scheme.primary),
                    ),
                    const SizedBox(height: AppSpacing.space4),
                    Text(l10n.editHabit, style: text.headlineMedium),
                    const SizedBox(height: AppSpacing.space4),
                    Text(
                      l10n.editHabitSubtitle,
                      style: text.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space12),
                    Text(
                      l10n.habitNameLabel,
                      style: text.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space4),
                    TextField(
                      controller: vm.nameController,
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        hintText: l10n.habitNameHint,
                        filled: true,
                        fillColor: scheme.surface,
                      ),
                      onTapOutside: (event) {
                        FocusScope.of(context).unfocus();
                      },
                    ),
                    const SizedBox(height: AppSpacing.space16),
                    Text(
                      l10n.frequency,
                      style: text.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space4),
                    _FrequencyField(
                      value: _frequencySummary(l10n, vm),
                      onTap: () => showFrequencySheet(context, vm),
                    ),
                    const SizedBox(height: AppSpacing.space16),
                    HabitReminderCard(
                      title: l10n.reminder,
                      reminderEnabled: vm.reminderEnabled,
                      onReminderChanged: vm.setReminderEnabled,
                      timeLabel: l10n.timeLabel,
                      time: vm.reminderTime,
                      onTimeTap: () => _pickReminderTime(context, vm),
                      startDateLabel: l10n.startDate,
                      startDate: vm.startDate,
                      onStartDateTap: () => _pickStartDate(context, vm),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.space20,
                AppSpacing.space12,
                AppSpacing.space20,
                AppSpacing.space8,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => _onSave(context, vm),
                      child: Text(l10n.saveChanges),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space8),
                  TextButton.icon(
                    onPressed: () {
                      // TODO: delete confirmation sheet
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: scheme.error,
                    ),
                    icon: const Icon(Icons.delete_outline, size: 20),
                    label: Text(l10n.deleteHabit),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// TODO : Refactor

String _frequencySummary(AppLocalizations l10n, HabitFormViewModel vm) {
  if (vm.frequency == HabitFrequency.daily) return l10n.frequencyDaily;
  final labels = weekdayLabels(l10n);
  final days = <String>[
    for (final day in weekdayOrder)
      if (vm.weekDays.contains(day)) labels[day]!,
  ];
  return days.isEmpty ? l10n.frequencySpecificDays : days.join(', ');
}

class _FrequencyField extends StatelessWidget {
  const _FrequencyField({required this.value, required this.onTap});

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

Future<void> _pickReminderTime(
  BuildContext context,
  HabitFormViewModel vm,
) async {
  final TimeOfDay? picked = await showTimePicker(
    context: context,
    initialTime: vm.reminderTime,
  );
  if (picked != null) vm.setReminderTime(picked);
}

Future<void> _pickStartDate(BuildContext context, HabitFormViewModel vm) async {
  final DateTime today = dateOnly(DateTime.now());
  final DateTime? picked = await showDatePicker(
    context: context,
    initialDate: vm.startDate,
    firstDate: DateTime(2000),
    lastDate: DateTime(today.year + 3, today.month, today.day),
  );
  if (picked != null) vm.setStartDate(picked);
}

Future<void> _onSave(BuildContext context, HabitFormViewModel vm) async {
  final l10n = AppLocalizations.of(context);
  final error = vm.validate();
  if (error != null) {
    final message = switch (error) {
      HabitFormError.nameRequired => l10n.habitNameRequired,
      HabitFormError.noDaySelected => l10n.chooseAtLeastOneDay,
    };
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
    return;
  }

  await context.read<TodayViewModel>().updateHabit(vm.build());
  if (!context.mounted) return;
  context.pop();
}