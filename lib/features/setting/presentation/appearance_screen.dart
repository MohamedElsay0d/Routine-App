import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/setting/domain/app_settings.dart';
import 'package:routine_app/features/setting/presentation/settings_view_model.dart';
import 'package:routine_app/features/setting/presentation/widgets/settings_option_row.dart';

class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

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
          Text(l10n.appearance, style: text.headlineMedium),
          const SizedBox(height: AppSpacing.space4),
          Text(
            l10n.appearanceSubtitle,
            style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.space24),
          Text(l10n.themeLabel, style: text.titleLarge),
          const SizedBox(height: AppSpacing.space12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.space8),
              child: Column(
                children: [
                  SettingsOptionRow(
                    title: l10n.themeSystem,
                    subtitle: l10n.matchThisDevice,
                    selected: vm.settings.themeMode == AppThemeMode.system,
                    onTap: () => vm.setThemeMode(AppThemeMode.system),
                  ),
                  SettingsOptionRow(
                    title: l10n.themeLight,
                    selected: vm.settings.themeMode == AppThemeMode.light,
                    onTap: () => vm.setThemeMode(AppThemeMode.light),
                  ),
                  SettingsOptionRow(
                    title: l10n.themeDark,
                    selected: vm.settings.themeMode == AppThemeMode.dark,
                    onTap: () => vm.setThemeMode(AppThemeMode.dark),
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