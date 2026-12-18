import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/habits/presentation/widgets/remind_me_card.dart';
import 'package:routine_app/features/habits/presentation/widgets/reminder_time_card.dart';

class StepThreeForm extends StatelessWidget {
  const StepThreeForm({
    super.key,
    required this.reminderEnabled,
    required this.onReminderChanged,
    required this.onReminderTimeTap,
    required this.reminderTime,
  });

  final bool reminderEnabled;
  final ValueChanged<bool> onReminderChanged;
  final TimeOfDay reminderTime;
  final VoidCallback onReminderTimeTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.space12,
      children: [
        RemindMeCard(
          label: l10n.remindMe,
          value: reminderEnabled,
          onChanged: onReminderChanged,
        ),
        ReminderTimeCard(
          label: l10n.reminderTime,
          time: reminderTime,
          enabled: reminderEnabled,
          onTap: onReminderTimeTap,
        ),
      ],
    );
  }
}
