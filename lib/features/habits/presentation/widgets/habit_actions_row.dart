import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';

class HabitActionsRow extends StatelessWidget {
  const HabitActionsRow({
    super.key,
    required this.onEdit,
    required this.onDelete,
  });

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Row(
      children: [
        FilledButton(
          onPressed: onEdit,
          style: FilledButton.styleFrom(
            minimumSize: const Size(176, 48),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.space16,
            ),
            backgroundColor: scheme.primaryContainer,
            foregroundColor: scheme.onPrimaryContainer,
          ),
          child: Text(l10n.edit),
        ),
        Expanded(
          child: TextButton(
            onPressed: onDelete,
            style: TextButton.styleFrom(foregroundColor: scheme.error),
            child: Text(l10n.delete),
          ),
        ),
      ],
    );
  }
}