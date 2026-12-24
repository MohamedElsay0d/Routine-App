import 'package:flutter/material.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/journal/domain/journal_entry_model.dart';
const List<String> _moodEmojis = <String>['😄', '🙂', '😐', '😕', '😞'];

class JournalEntryCard extends StatelessWidget {
  const JournalEntryCard({super.key, 
    required this.entry,
    required this.moodLabel,
    required this.timeLabel,
  });

  final JournalEntryModel entry;
  final String moodLabel;
  final String timeLabel;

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
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(AppRadius.input),
                  ),
                  child: Text(
                    _moodEmojis[entry.mood.index],
                    style: const TextStyle(fontSize: 22),
                  ),
                ),
                const SizedBox(width: AppSpacing.space12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(moodLabel, style: text.titleMedium),
                      const SizedBox(height: 2),
                      Text(
                        timeLabel,
                        style: text.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (entry.note != null) ...<Widget>[
              const SizedBox(height: AppSpacing.space12),
              Text(
                entry.note!,
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}