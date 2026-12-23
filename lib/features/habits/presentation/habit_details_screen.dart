import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/router/app_router.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';
import 'package:routine_app/features/habits/domain/habit_streak.dart';
import 'package:routine_app/features/habits/presentation/widgets/delete_habit_sheet.dart';
import 'package:routine_app/features/habits/presentation/widgets/habit_actions_row.dart';
import 'package:routine_app/features/habits/presentation/widgets/habit_notes_section.dart';
import 'package:routine_app/features/habits/presentation/widgets/month_calendar_card.dart';
import 'package:routine_app/features/habits/presentation/widgets/streak_card.dart';
import 'package:routine_app/features/habits/presentation/widgets/week_strip.dart';
import 'package:routine_app/features/today/presentation/today_view_model.dart';

class HabitDetailsScreen extends StatelessWidget {
  const HabitDetailsScreen({super.key, required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final vm = context.watch<TodayViewModel>();
    final habit = vm.habitById(habitId);
    final completedDateKeys = vm.completedDateKeysFor(habitId);
    final streak = habit == null
        ? 0
        : currentStreak(
            habit: habit,
            completedDateKeys: completedDateKeys,
            today: vm.today,
          );
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(l10n.habitDetails),
      ),
      body: habit == null
          ? const SizedBox.shrink()
          : _DetailsContent(
              habit: habit,
              streak: streak,
              today: vm.today,
              completedDateKeys: completedDateKeys,
              onSaveNote: (note) => vm.updateHabit(habit.copyWith(notes: note)),
              onDelete: () async {
                final confirmed = await showDeleteHabitSheet(
                  context,
                  habitTitle: habit.title,
                );
                if (confirmed != true || !context.mounted) return;
                await vm.deleteHabit(habit.id);
                if (!context.mounted) return;
                context.pop();
              },
            ),
    );
  }
}

class _DetailsContent extends StatelessWidget {
  const _DetailsContent({
    super.key,
    required this.habit,
    required this.streak,
    required this.today,
    required this.completedDateKeys,
    required this.onSaveNote,
    required this.onDelete,
  });

  final HabitModel habit;
  final streak;
  final DateTime today;
  final Set<String> completedDateKeys;
  final Future<void> Function(String? note) onSaveNote;
  final VoidCallback onDelete;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.space20,
        AppSpacing.space8,
        AppSpacing.space20,
        AppSpacing.space24,
      ),
      children: [
        Text(
          l10n.yourRoutine,
          style: text.headlineSmall?.copyWith(color: scheme.primary),
        ),
        const SizedBox(height: AppSpacing.space4),
        Text(habit.title, style: text.headlineLarge),
        const SizedBox(height: AppSpacing.space4),
        Text(
          _scheduleLabel(context, habit),
          style: text.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.space8),
        StreakCard(streak: streak),
        const SizedBox(height: AppSpacing.space16),
        WeekStrip(today: today, completedDateKeys: completedDateKeys),
        const SizedBox(height: AppSpacing.space12),
        MonthCalendarCard(
          habit: habit,
          today: today,
          completedDateKeys: completedDateKeys,
        ),
        const SizedBox(height: AppSpacing.space16),
        HabitNotesSection(
          notes: habit.notes,
          onTap: () async {
            final note = await showHabitNoteDialog(
              context,
              initialNote: habit.notes,
            );
            if (note == null) return;
            await onSaveNote(note.isEmpty ? null : note);
          },
        ),
        const SizedBox(height: AppSpacing.space24),

        HabitActionsRow(
          onEdit: () {
            context.push(AppRoutes.habitEdit(habit.id));
          },
          onDelete: onDelete,
        ),
      ],
    );
  }
}

String _scheduleLabel(BuildContext context, HabitModel habit) {
  final l10n = AppLocalizations.of(context);
  final labels = <int, String>{
    DateTime.monday: l10n.weekdayMon,
    DateTime.tuesday: l10n.weekdayTue,
    DateTime.wednesday: l10n.weekdayWed,
    DateTime.thursday: l10n.weekdayThu,
    DateTime.friday: l10n.weekdayFri,
    DateTime.saturday: l10n.weekdaySat,
    DateTime.sunday: l10n.weekdaySun,
  };

  final frequency = habit.weekDays.length == 7
      ? l10n.frequencyDaily
      : <String>[
          for (final day in <int>[
            DateTime.monday,
            DateTime.tuesday,
            DateTime.wednesday,
            DateTime.thursday,
            DateTime.friday,
            DateTime.saturday,
            DateTime.sunday,
          ])
            if (habit.weekDays.contains(day)) labels[day]!,
        ].join(', ');

  final minutes = habit.reminderMinutes;
  final time = minutes == null
      ? null
      : TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60).format(context);

  return <String>[if (frequency.isNotEmpty) frequency, ?time].join(' · ');
}
