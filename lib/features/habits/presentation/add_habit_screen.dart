import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/habits/presentation/habit_form_view_model.dart';
import 'package:routine_app/features/habits/presentation/step_one_form.dart';
import 'package:routine_app/features/habits/presentation/step_three_form.dart';
import 'package:routine_app/features/habits/presentation/step_two_form.dart';
import 'package:routine_app/features/habits/presentation/widgets/bottom_action.dart';
import 'package:routine_app/features/habits/presentation/widgets/step_header_progress.dart';
import 'package:routine_app/features/today/presentation/today_view_model.dart';

class AddHabitScreen extends StatelessWidget {
  const AddHabitScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HabitFormViewModel(),
      child: const _AddHabitView(),
    );
  }
}

class _AddHabitView extends StatelessWidget {
  const _AddHabitView();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HabitFormViewModel>();
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);
    final steps = <(String, String)>[
      (l10n.makeItYours, l10n.makeItYoursSubtitle),
      (l10n.findYourRhythm, l10n.findYourRhythmSubtitle),
      (l10n.makeTimeForIt, l10n.makeTimeForItSubtitle),
    ];
    final (title, subtitle) = steps[controller.step];

    return PopScope(
      canPop: controller.step == 0,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (!didPop) controller.back();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => _onBack(context),
            icon: const Icon(Icons.arrow_back),
          ),
          title: Text(l10n.addHabit),
        ),
        body: SafeArea(
          top: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StepProgressHeader(
                step: controller.step,
                total: HabitFormViewModel.totalSteps,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.space20,
                    vertical: AppSpacing.space24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: text.headlineMedium),
                      const SizedBox(height: AppSpacing.space8),
                      Text(
                        subtitle,
                        style: text.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.space24),
                      _stepBody(context, controller),
                    ],
                  ),
                ),
              ),
              BottomAction(
                label: controller.isLastStep
                    ? l10n.saveHabit
                    : l10n.continueAction,
                onPressed: () => _onPrimaryPressed(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _stepBody(BuildContext context, HabitFormViewModel c) {
  return switch (c.step) {
    0 => StepOneForm(
      nameController: c.nameController,
      selectedIcon: c.icon,
      selectedAccentIndex: c.accentIndex,
      onIconSelected: c.setIcon,
      onAccentSelected: c.setAccent,
    ),
    1 => StepTwoForm(
      frequency: c.frequency,
      onFrequencyChanged: c.setFrequency,
      weekDays: c.weekDays,
      onWeekDayToggled: c.toggleDay,
    ),
    _ => StepThreeForm(
      reminderEnabled: c.reminderEnabled,
      onReminderChanged: c.setReminderEnabled,
      reminderTime: c.reminderTime,
      onReminderTimeTap: () => _pickReminderTime(context, c),
      startDate: c.startDate,
      onStartDateTap: () => _pickStartDate(context, c),
    ),
  };
}

void _onBack(BuildContext context) {
  final c = context.read<HabitFormViewModel>();
  if (!c.back()) context.pop();
}

Future<void> _onPrimaryPressed(BuildContext context) async {
  final c = context.read<HabitFormViewModel>();
  final l10n = AppLocalizations.of(context);

  final error = c.validateStep();
  if (error != null) {
    final message = switch (error) {
      HabitFormError.nameRequired => l10n.habitNameRequired,
      HabitFormError.noDaySelected => l10n.chooseAtLeastOneDay,
    };
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
    return;
  }

  if (!c.isLastStep) {
    c.next();
    return;
  }

  await context.read<TodayViewModel>().addHabit(c.build());
  if (!context.mounted) return;
  context.pop();
}

Future<void> _pickReminderTime(
  BuildContext context,
  HabitFormViewModel c,
) async {
  final TimeOfDay? picked = await showTimePicker(
    context: context,
    initialTime: c.reminderTime,
  );
  if (picked != null) c.setReminderTime(picked);
}

Future<void> _pickStartDate(BuildContext context, HabitFormViewModel c) async {
  final DateTime today = dateOnly(DateTime.now());
  final DateTime? picked = await showDatePicker(
    context: context,
    initialDate: c.startDate.isBefore(today) ? today : c.startDate,
    firstDate: today,
    lastDate: DateTime(today.year + 3, today.month, today.day),
  );
  if (picked != null) c.setStartDate(picked);
}
