import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_radius.dart';

class HabitNotesSection extends StatelessWidget {
  const HabitNotesSection({
    super.key,
    required this.notes,
    required this.onTap,
  });

  final String? notes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);
    final note = notes?.trim() ?? '';
    final hasNote = note.isNotEmpty;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.input),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.notes, style: text.titleLarge),
          Text(
            hasNote ? note : l10n.addNote,
            style: text.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant.withValues(
                alpha: hasNote ? 1 : 0.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Future<String?> showHabitNoteDialog(
  BuildContext context, {
  String? initialNote,
}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _HabitNoteDialog(initialNote: initialNote),
  );
}

class _HabitNoteDialog extends StatefulWidget {
  const _HabitNoteDialog({this.initialNote});

  final String? initialNote;

  @override
  State<_HabitNoteDialog> createState() => _HabitNoteDialogState();
}

class _HabitNoteDialogState extends State<_HabitNoteDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialNote ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    Navigator.of(context).pop(_controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(l10n.notes, style: text.titleLarge),
      content: TextField(
        controller: _controller,
        autofocus: true,
        minLines: 2,
        maxLines: 4,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(hintText: l10n.noteHint),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _save, child: Text(l10n.saveNote)),
      ],
    );
  }
}
