import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/stats/presentation/stats_view_model.dart';
import 'package:routine_app/features/stats/presentation/widgets/heatmap_card.dart';

class StatsHeatmapScreen extends StatelessWidget {
  const StatsHeatmapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);
    final vm = context.watch<StatsViewModel>();
    final locale = Localizations.localeOf(context).toLanguageTag();
    final days = vm.heatmapDays;
    final rangeFormat = DateFormat('d MMMM', locale);
    final rangeLabel = days.isEmpty
        ? ''
        : '${rangeFormat.format(days.first.date)} – ${rangeFormat.format(days.last.date)}';

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(l10n.navStats),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.space20,
          AppSpacing.space8,
          AppSpacing.space20,
          AppSpacing.space24,
        ),
        children: [
          Text(
            l10n.yourRoutine,
            style: text.labelSmall?.copyWith(color: scheme.primary),
          ),
          const SizedBox(height: AppSpacing.space4),
          Text(l10n.heatmapTitle, style: text.headlineMedium),
          const SizedBox(height: AppSpacing.space4),
          Text(
            l10n.heatmapSubtitle,
            style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.space20),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.space16,
                vertical: AppSpacing.space12,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_month_outlined,
                    size: 24,
                    color: scheme.primary,
                  ),
                  const SizedBox(width: AppSpacing.space12),
                  Expanded(
                    child: Text(l10n.dateRangeLabel, style: text.bodyLarge),
                  ),
                  Text(
                    l10n.last5Weeks,
                    style: text.bodyLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.space16),
          HeatmapCard(days: days, maxCount: vm.heatmapMax),
          const SizedBox(height: AppSpacing.space16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.space16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(rangeLabel, style: text.titleMedium),
                  const SizedBox(height: AppSpacing.space8),
                  Text(
                    l10n.heatmapCaption,
                    style: text.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}