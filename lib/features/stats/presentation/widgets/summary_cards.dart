import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';

class StatsSummaryCards extends StatelessWidget {
  const StatsSummaryCards({
    super.key,
    required this.bestStreakDays,
    required this.totalCheckIns,
  });

  final int bestStreakDays;
  final int totalCheckIns;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _SummaryCard(
              icon: Icons.local_fire_department_outlined,
              label: l10n.bestStreak,
              value: l10n.daysCount(bestStreakDays),
            ),
          ),
          const SizedBox(width: AppSpacing.space12),
          Expanded(
            child: _SummaryCard(
              icon: Icons.check,
              label: l10n.totalCheckIns,
              value: '$totalCheckIns',
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 24, color: scheme.onSurface),
            const SizedBox(height: AppSpacing.space8),
            Text(
              label,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.space4),
            Text(value, style: text.headlineSmall),
          ],
        ),
      ),
    );
  }
}