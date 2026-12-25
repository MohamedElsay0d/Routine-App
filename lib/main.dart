import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/core/router/app_router.dart';
import 'package:routine_app/core/storage/app_storage.dart';
import 'package:routine_app/core/theme/app_theme.dart';
import 'package:routine_app/features/habits/data/habit_repo.dart';
import 'package:routine_app/features/journal/data/journal_repo.dart';
import 'package:routine_app/features/journal/presentation/journal_view_model.dart';
import 'package:routine_app/features/setting/data/settings_repo.dart';
import 'package:routine_app/features/setting/presentation/settings_view_model.dart';
import 'package:routine_app/features/stats/presentation/stats_view_model.dart';
import 'package:routine_app/features/today/presentation/today_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStorage.init();
  runApp(const RoutineApp());
}

class RoutineApp extends StatelessWidget {
  const RoutineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SettingsViewModel(SettingsRepo()),
        ),
        ChangeNotifierProvider(create: (_) => TodayViewModel(HabitRepo())),
        ChangeNotifierProvider(
          create: (context) =>
              StatsViewModel(context.read<TodayViewModel>()),
        ),
        ChangeNotifierProvider(create: (_) => JournalViewModel(JournalRepo())),
      ],
      child: Consumer<SettingsViewModel>(
        builder: (context, settings, _) {
          return MaterialApp.router(
            routerConfig: AppRouter.router,
            onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
            debugShowCheckedModeBanner: false,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            locale: settings.locale,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: settings.themeMode,
          );
        },
      ),
    );
  }
}