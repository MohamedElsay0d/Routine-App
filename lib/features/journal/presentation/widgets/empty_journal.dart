import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';

class EmptyJournal extends StatelessWidget {
  const EmptyJournal({super.key, required this.onLogMood});

  final VoidCallback onLogMood;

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
          children: <Widget>[
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(AppRadius.button),
              ),
              child: Icon(
                Icons.menu_book_outlined,
                size: 28,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.space16),
            Text(
              l10n.journalEmptyTitle,
              textAlign: TextAlign.center,
              style: text.headlineSmall,
            ),
            const SizedBox(height: AppSpacing.space8),
            Text(
              l10n.journalEmptyBody,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.space20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onLogMood,
                child: Text(l10n.logYourMood),
              ),
            ),
          ],
        ),
      ),
    );
  }
}