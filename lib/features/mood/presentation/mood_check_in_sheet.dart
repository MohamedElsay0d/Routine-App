import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/journal/domain/journal_entry_model.dart';
import 'package:routine_app/features/journal/presentation/journal_view_model.dart';
import 'package:routine_app/features/mood/presentation/widgets/mood_tile.dart';

class MoodCheckInSheet extends StatefulWidget {
  const new({super.key});

  @override
  State<MoodCheckInSheet> createState() => _MoodCheckInSheetState();
}

class _MoodCheckInSheetState extends State<MoodCheckInSheet> {
  late int _selected;
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final entry = context.read<JournalViewModel>().todayEntry;
    _selected = entry?.mood.index ?? MoodLevel.good.index;
    _noteController.text = entry?.note ?? '';
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);

    final moods = <MoodOption>[
      MoodOption('😄', l10n.moodGreat),
      MoodOption('🙂', l10n.moodGood),
      MoodOption('😐', l10n.moodOkay),
      MoodOption('😕', l10n.moodLow),
      MoodOption('😞', l10n.moodBad),
    ];

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.space20,
            0,
            AppSpacing.space20,
            AppSpacing.space24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      l10n.howAreYouFeeling,
                      style: text.headlineSmall,
                    ),
                  ),
                  Material(
                    color: scheme.surfaceContainerHighest,
                    shape: const CircleBorder(),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.space8),
                        child: Icon(
                          Icons.close,
                          size: 20,
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.space4),
              Text(
                l10n.moodSubtitle,
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.space16),
              Row(
                spacing: AppSpacing.space8,
                children: [
                  for (var i = 0; i < moods.length; i++)
                    Expanded(
                      child: MoodTile(
                        emoji: moods[i].emoji,
                        label: moods[i].label,
                        selected: _selected == i,
                        onTap: () => setState(() => _selected = i),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.space20),
              Text(
                l10n.moodNoteLabel,
                style: text.labelMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.space8),
              TextField(
                controller: _noteController,
                minLines: 2,
                maxLines: 3,
                decoration: InputDecoration(hintText: l10n.moodNoteHint),
              ),
              const SizedBox(height: AppSpacing.space20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => _save(context),
                  child: Text(l10n.saveCheckIn),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _save(BuildContext context) async {
    final vm = context.read<JournalViewModel>();
    await vm.saveCheckIn(
      mood: MoodLevel.values[_selected],
      note: _noteController.text,
    );
    if (!context.mounted) return;
    Navigator.of(context).pop();
  }
}
