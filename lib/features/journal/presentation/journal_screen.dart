import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/journal/domain/journal_entry_model.dart';
import 'package:routine_app/features/journal/presentation/journal_view_model.dart';
import 'package:routine_app/features/journal/presentation/widgets/empty_journal.dart';
import 'package:routine_app/features/journal/presentation/widgets/journal_entry_card.dart';
import 'package:routine_app/features/mood/presentation/mood_check_in_sheet.dart';

void _openMoodSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => const MoodCheckInSheet(),
  );
}

String _moodLabel(AppLocalizations l10n, MoodLevel mood) {
  switch (mood) {
    case MoodLevel.great:
      return l10n.moodGreat;
    case MoodLevel.good:
      return l10n.moodGood;
    case MoodLevel.okay:
      return l10n.moodOkay;
    case MoodLevel.low:
      return l10n.moodLow;
    case MoodLevel.bad:
      return l10n.moodBad;
  }
}

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);
    final vm = context.watch<JournalViewModel>();
    final locale = Localizations.localeOf(context).toLanguageTag();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.space20,
            AppSpacing.space16,
            AppSpacing.space20,
            AppSpacing.space80,
          ),
          children: [
            Text(
              l10n.journalLabel,
              style: text.labelSmall?.copyWith(color: scheme.primary),
            ),
            const SizedBox(height: AppSpacing.space4),
            Text(l10n.navJournal, style: text.headlineMedium),
            const SizedBox(height: AppSpacing.space4),
            Text(
              l10n.journalSubtitle,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.space20),
            if (!vm.hasEntries)
              EmptyJournal(onLogMood: () => _openMoodSheet(context))
            else ...[
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonalIcon(
                  onPressed: () => _openMoodSheet(context),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.logYourMood),
                ),
              ),
              const SizedBox(height: AppSpacing.space24),
              for (final entry in vm.entries) ...[
                Text(
                  DateFormat('EEEE, d MMMM', locale).format(entry.date),
                  style: text.titleLarge,
                ),
                const SizedBox(height: AppSpacing.space12),
                JournalEntryCard(
                  entry: entry,
                  moodLabel: _moodLabel(l10n, entry.mood),
                  timeLabel: DateFormat(
                    'h:mm a',
                    locale,
                  ).format(entry.createdAt.toLocal()),
                ),
                const SizedBox(height: AppSpacing.space20),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
