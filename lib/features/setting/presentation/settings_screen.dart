import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/router/app_router.dart';
import 'package:routine_app/core/theme/app_radius.dart';
import 'package:routine_app/core/theme/app_spacing.dart';
import 'package:routine_app/features/setting/domain/app_settings.dart';
import 'package:routine_app/features/setting/presentation/settings_view_model.dart';
import 'package:routine_app/features/setting/presentation/widgets/settings_tile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final l10n = AppLocalizations.of(context);
    final vm = context.watch<SettingsViewModel>();

    final themeSummary = switch (vm.settings.themeMode) {
      AppThemeMode.system => l10n.themeSummarySystem,
      AppThemeMode.light => l10n.themeSummaryLight,
      AppThemeMode.dark => l10n.themeSummaryDark,
    };
    final languageSummary = switch (vm.settings.language) {
      AppLanguage.system => l10n.languageSummarySystem,
      AppLanguage.english => l10n.languageEnglish,
      AppLanguage.arabic => l10n.languageArabic,
    };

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
              l10n.makeItYours,
              style: text.labelSmall?.copyWith(color: scheme.primary),
            ),
            const SizedBox(height: AppSpacing.space4),
            Text(l10n.navSettings, style: text.headlineMedium),
            const SizedBox(height: AppSpacing.space4),
            Text(
              l10n.settingsSubtitle,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.space20),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  SettingsTile(
                    icon: Icons.wb_sunny_outlined,
                    title: l10n.appearance,
                    subtitle: themeSummary,
                    onTap: () => context.push(AppRoutes.settingsAppearance),
                  ),
                  const Divider(
                    indent: AppSpacing.space16,
                    endIndent: AppSpacing.space16,
                  ),
                  SettingsTile(
                    icon: Icons.language,
                    title: l10n.language,
                    subtitle: languageSummary,
                    onTap: () => context.push(AppRoutes.settingsLanguage),
                  ),
                  const Divider(
                    indent: AppSpacing.space16,
                    endIndent: AppSpacing.space16,
                  ),
                  SettingsTile(
                    icon: Icons.notifications_none,
                    title: l10n.reminders,
                    subtitle: l10n.allowHabitNotifications,
                    onTap: () => vm.setRemindersEnabled(!vm.remindersEnabled),
                    trailing: Switch(
                      value: vm.remindersEnabled,
                      onChanged: vm.setRemindersEnabled,
                    ),
                  ),
                ],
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
                      l10n.settingsOfflineInfo,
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
      ),
    );
  }
}
