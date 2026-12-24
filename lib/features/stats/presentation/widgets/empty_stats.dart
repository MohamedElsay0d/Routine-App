import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';

class EmptyStats extends StatelessWidget {
  const EmptyStats({super.key, required this.onGoToToday});

  final VoidCallback onGoToToday;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space24),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(AppRadius.button),
              ),
              child: Icon(
                Icons.bar_chart,
                size: 28,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.space16),
            Text(l10n.statsEmptyTitle, style: text.headlineSmall),
            const SizedBox(height: AppSpacing.space8),
            Text(
              l10n.statsEmptyBody,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.space20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onGoToToday,
                child: Text(l10n.goToToday),
              ),
            ),
          ],
        ),
      ),
    );
  }
}