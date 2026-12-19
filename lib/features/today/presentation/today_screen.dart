import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/router/app_router.dart';
import 'package:routine_app/core/theme/app_palette.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/mood/presentation/mood_check_in_sheet.dart';
import 'package:routine_app/features/mood/presentation/widgets/mood_row.dart';
import 'package:routine_app/features/today/presentation/today_view_model.dart';
import 'package:routine_app/features/today/presentation/widgets/empty_habits.dart';
import 'package:routine_app/features/today/presentation/widgets/header.dart';
import 'package:routine_app/features/today/presentation/widgets/progress_card.dart';
import 'package:routine_app/features/today/presentation/widgets/tile.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({
    required this.onToggleTheme,
    required this.onToggleLocale,
    super.key,
  });

  final VoidCallback onToggleTheme;
  final VoidCallback onToggleLocale;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);
    final vm = context.watch<TodayViewModel>();

    final palette = theme.extension<AppPalette>()!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateLabel = DateFormat('EEEE, d MMMM', locale).format(vm.today);

    if (vm.todayHabits.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.space20,
              AppSpacing.space16,
              AppSpacing.space20,
              AppSpacing.space24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Header(
                  dateLabel: dateLabel,
                  text: text,
                  scheme: scheme,
                  onToggleLocale: onToggleLocale,
                  onToggleTheme: onToggleTheme,
                ),
                Text(l10n.goodMorning, style: text.headlineMedium),
                const SizedBox(height: AppSpacing.space4),
                Text(
                  l10n.todaySubtitle,
                  style: text.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.space20),
                Expanded(
                  child: EmptyHabits(
                    onAddHabit: () {
                      context.push(AppRoutes.addHabit);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.space20,
            AppSpacing.space16,
            AppSpacing.space20,
            AppSpacing.space80,
          ),
          children: <Widget>[
            Header(
              dateLabel: dateLabel,
              text: text,
              scheme: scheme,
              onToggleLocale: onToggleLocale,
              onToggleTheme: onToggleTheme,
            ),
            Text(l10n.goodMorning, style: text.headlineMedium),
            const SizedBox(height: AppSpacing.space4),
            Text(
              l10n.todaySubtitle,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.space20),
            ProgressCard(l10n: l10n, vm: vm),
            const SizedBox(height: AppSpacing.space20),
            Text(l10n.yourHabits, style: text.titleLarge),
            const SizedBox(height: AppSpacing.space12),
            for (final habit in vm.todayHabits)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.space8),
                child: Tile(
                  habit: habit,
                  accent:
                      palette.habitAccents[habit.accentIndex %
                          palette.habitAccents.length],
                  done: vm.isCompleted(habit.id),
                  onTap: () => vm.toggleHabit(habit.id),
                  onDetailsTap: () =>
                      context.push(AppRoutes.habitDetails(habit.id)),
                ),
              ),
            const SizedBox(height: AppSpacing.space32),
            MoodRow(
              label: l10n.howAreYouFeeling,
              onTap: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                showDragHandle: true,
                builder: (_) => const MoodCheckInSheet(),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: vm.todayHabits.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: () {
                context.push(AppRoutes.addHabit);
              },
              icon: const Icon(Icons.add),
              label: Text(l10n.addHabit),
            ),
    );
  }
}
