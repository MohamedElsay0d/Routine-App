import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/setting/domain/app_settings.dart';
import 'package:routine_app/features/setting/presentation/settings_view_model.dart';
import 'package:routine_app/features/setting/presentation/widgets/settings_option_row.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);
    final vm = context.watch<SettingsViewModel>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(l10n.navSettings),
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
            l10n.preferencesLabel,
            style: text.labelSmall?.copyWith(color: scheme.primary),
          ),
          const SizedBox(height: AppSpacing.space4),
          Text(l10n.language, style: text.headlineMedium),
          const SizedBox(height: AppSpacing.space4),
          Text(
            l10n.languageSubtitle,
            style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.space20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.space8),
              child: Column(
                children: [
                  SettingsOptionRow(
                    title: l10n.languageEnglish,
                    selected: vm.settings.language == AppLanguage.english,
                    onTap: () => vm.setLanguage(AppLanguage.english),
                  ),
                  SettingsOptionRow(
                    title: l10n.languageArabic,
                    subtitle: l10n.languageArabicSubtitle,
                    selected: vm.settings.language == AppLanguage.arabic,
                    onTap: () => vm.setLanguage(AppLanguage.arabic),
                  ),
                  SettingsOptionRow(
                    title: l10n.languageSystem,
                    subtitle: l10n.matchThisDevice,
                    selected: vm.settings.language == AppLanguage.system,
                    onTap: () => vm.setLanguage(AppLanguage.system),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.space16),
          Container(
            padding: const EdgeInsets.all(AppSpacing.space16),
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  size: 20,
                  color: scheme.onPrimaryContainer,
                ),
                const SizedBox(width: AppSpacing.space12),
                Expanded(
                  child: Text(
                    l10n.languageInfo,
                    style: text.bodyMedium?.copyWith(
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}