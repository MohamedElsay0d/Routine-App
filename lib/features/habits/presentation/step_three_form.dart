import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/habits/presentation/widgets/keep_it_flexibe_card.dart';
import 'package:routine_app/features/habits/presentation/widgets/start_date_card.dart';

class StepThreeForm extends StatelessWidget {
  const StepThreeForm({
    super.key,
    required this.startDate,
    required this.onStartDateTap,
  });

  final DateTime startDate;
  final VoidCallback onStartDateTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.space12,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.space12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.startDate, style: text.titleMedium),
              const SizedBox(height: AppSpacing.space12),
              StartDateCard(
                label: l10n.starts,
                date: startDate,
                onTap: onStartDateTap,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.space12),
          child: KeepItFlexibleCard(
            title: l10n.keepItFlexible,
            body: l10n.keepItFlexibleBody,
          ),
        ),
      ],
    );
  }
}
