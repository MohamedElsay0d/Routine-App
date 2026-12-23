import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';

class HabitReminderCard extends StatelessWidget {
  const HabitReminderCard({
    super.key,
    required this.title,
    required this.reminderEnabled,
    required this.onReminderChanged,
    required this.timeLabel,
    required this.time,
    required this.onTimeTap,
    required this.startDateLabel,
    required this.startDate,
    required this.onStartDateTap,
  });

  final String title;
  final bool reminderEnabled;
  final ValueChanged<bool> onReminderChanged;
  final String timeLabel;
  final TimeOfDay time;
  final VoidCallback onTimeTap;
  final String startDateLabel;
  final DateTime startDate;
  final VoidCallback onStartDateTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateValue = DateFormat('d MMMM', locale).format(startDate);
    final timeValueColor = reminderEnabled ? scheme.onSurface : scheme.outline;
    final timeLabelColor = reminderEnabled
        ? scheme.onSurfaceVariant
        : scheme.outline;

    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.button),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 48,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.space16,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: text.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Switch(
                    value: reminderEnabled,
                    onChanged: onReminderChanged,
                  ),
                ],
              ),
            ),
          ),
          const Divider(
            height: 1,
            thickness: 1,
            indent: AppSpacing.space16,
            endIndent: AppSpacing.space16,
          ),
          InkWell(
            onTap: reminderEnabled ? onTimeTap : null,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.space16,
                AppSpacing.space12,
                AppSpacing.space16,
                AppSpacing.space4,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      timeLabel,
                      style: text.bodyMedium?.copyWith(color: timeLabelColor),
                    ),
                  ),
                  Text(
                    time.format(context),
                    style: text.bodyMedium?.copyWith(
                      color: timeValueColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          InkWell(
            onTap: onStartDateTap,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.space16,
                AppSpacing.space4,
                AppSpacing.space16,
                AppSpacing.space12,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      startDateLabel,
                      style: text.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Text(
                    dateValue,
                    style: text.bodyMedium?.copyWith(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}