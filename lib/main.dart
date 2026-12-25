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

  final habitRepo = HabitRepo();
  final settingsViewModel = SettingsViewModel(SettingsRepo());
  final todayViewModel = TodayViewModel(habitRepo);

  runApp(
    RoutineApp(
      settingsViewModel: settingsViewModel,
      todayViewModel: todayViewModel,
      statsViewModel: StatsViewModel(todayViewModel),
      journalViewModel: JournalViewModel(JournalRepo()),
    ),
  );
}

class RoutineApp extends StatelessWidget {
  const RoutineApp({
    super.key,
    required this.settingsViewModel,
    required this.todayViewModel,
    required this.statsViewModel,
    required this.journalViewModel,
  });

  final SettingsViewModel settingsViewModel;
  final TodayViewModel todayViewModel;
  final StatsViewModel statsViewModel;
  final JournalViewModel journalViewModel;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settingsViewModel),
        ChangeNotifierProvider.value(value: todayViewModel),
        ChangeNotifierProvider.value(value: statsViewModel),
        ChangeNotifierProvider.value(value: journalViewModel),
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