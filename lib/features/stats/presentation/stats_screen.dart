import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/router/app_router.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/stats/presentation/stats_view_model.dart';
import 'package:routine_app/features/stats/presentation/widgets/completion_card.dart';
import 'package:routine_app/features/stats/presentation/widgets/empty_stats.dart';
import 'package:routine_app/features/stats/presentation/widgets/summary_cards.dart';
import 'package:routine_app/features/stats/presentation/widgets/weekly_bars_card.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);
    final vm = context.watch<StatsViewModel>();

    if (!vm.hasStats) {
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
              Text(
                l10n.yourProgress,
                style: text.labelSmall?.copyWith(color: scheme.primary),
              ),
              const SizedBox(height: AppSpacing.space4),
              Text(l10n.navStats, style: text.headlineMedium),
              const SizedBox(height: AppSpacing.space4),
              Text(
                l10n.statsEmptySubtitle,
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.space20),
              EmptyStats(
                onGoToToday: () {
                  context.go(AppRoutes.today);
                },
              ),
            ],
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
            Text(
              l10n.yourRoutine,
              style: text.labelSmall?.copyWith(color: scheme.primary),
            ),
            const SizedBox(height: AppSpacing.space4),
            Text(l10n.statsActivityTitle, style: text.headlineMedium),
            const SizedBox(height: AppSpacing.space4),
            Text(
              l10n.statsActivitySubtitle,
              style: text.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.space20),
            CompletionCard(percent: vm.completionPercent),
            const SizedBox(height: AppSpacing.space12),
            WeeklyBarsCard(days: vm.weekDays, maxCount: vm.weekDaysMax),
            const SizedBox(height: AppSpacing.space16),
            StatsSummaryCards(
              bestStreakDays: vm.bestStreakDays,
              totalCheckIns: vm.totalCheckIns,
            ),
            const SizedBox(height: AppSpacing.space16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.tonalIcon(
                onPressed: () {
                  context.push(AppRoutes.statsHeatmap);
                },
                icon: const Icon(Icons.grid_view_rounded),
                label: Text(l10n.viewHeatmap),
              ),
            ),
          ],
        ),
      ),
    );
  }
}