import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/today/presentation/today_view_model.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({super.key, required this.vm, required this.l10n});

  final TodayViewModel vm;
  final AppLocalizations l10n;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;

    final totalHabitsToday = vm.todayHabits.length;
    final done = vm.completeCountToday;
    final progress = totalHabitsToday == 0 ? 0.0 : done / totalHabitsToday;
    final String label;
    if (vm.allDoneToday) {
      label = l10n.progressDone;
    } else if (done == 0) {
      label = l10n.progressStart;
    } else {
      label = l10n.progressSteady;
    }
    return Container(
      padding: const EdgeInsets.all(AppSpacing.space16),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: AppRadius.cardBorder,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.dailyProgress,
                  style: text.labelSmall?.copyWith(
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: AppSpacing.space4),
                Text(
                  label,
                  style: text.titleLarge?.copyWith(
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: AppSpacing.space4),
                Text(
                  l10n.habitsCheckedOff(done),
                  style: text.labelMedium?.copyWith(
                    color: scheme.onPrimaryContainer.withValues(alpha: 0.75),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.space16),
          SizedBox(
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 70,
                  height: 70,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 6,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Text(
                  l10n.progressOf(done, totalHabitsToday),
                  style: text.titleMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
