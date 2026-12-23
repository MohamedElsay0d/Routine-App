import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';

Future<bool?> showDeleteHabitSheet(
  BuildContext context, {
  required String habitTitle,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _DeleteHabitSheet(habitTitle: habitTitle),
  );
}

class _DeleteHabitSheet extends StatelessWidget {
  const _DeleteHabitSheet({required this.habitTitle});

  final String habitTitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.space24,
          0,
          AppSpacing.space24,
          AppSpacing.space16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.deleteHabitTitle, style: text.headlineSmall),
                      const SizedBox(height: AppSpacing.space4),
                      Text(
                        l10n.deleteHabitBody(habitTitle),
                        style: text.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.space8),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  icon: Icon(Icons.close, color: scheme.onSurface),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space16),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: scheme.error,
                foregroundColor: scheme.onError,
              ),
              child: Text(l10n.deleteHabit),
            ),
            const SizedBox(height: AppSpacing.space12),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(false),
              style: FilledButton.styleFrom(
                backgroundColor: scheme.primaryContainer,
                foregroundColor: scheme.onPrimaryContainer,
              ),
              child: Text(l10n.keepHabit),
            ),
          ],
        ),
      ),
    );
  }
}