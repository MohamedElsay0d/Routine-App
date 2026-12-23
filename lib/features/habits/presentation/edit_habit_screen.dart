import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/habits/domain/functionality_of_edit_habit.dart';
import 'package:routine_app/features/habits/presentation/habit_form_view_model.dart';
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
                    FrequencyField(
                      value: frequencySummary(l10n, vm),
                      onTap: () => showFrequencySheet(context, vm),
                    ),
                    const SizedBox(height: AppSpacing.space16),
                    HabitReminderCard(
                      title: l10n.reminder,
                      reminderEnabled: vm.reminderEnabled,
                      onReminderChanged: vm.setReminderEnabled,
                      timeLabel: l10n.timeLabel,
                      time: vm.reminderTime,
                      onTimeTap: () => pickReminderTime(context, vm),
                      startDateLabel: l10n.startDate,
                      startDate: vm.startDate,
                      onStartDateTap: () =>pickStartDate(context, vm),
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
                      onPressed: () => onSave(context, vm),
                      child: Text(l10n.saveChanges),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
