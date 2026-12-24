import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/router/app_router.dart';
import 'package:routine_app/core/storage/app_storage.dart';
import 'package:routine_app/core/theme/app_theme.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/features/habits/data/habit_repo.dart';
import 'package:routine_app/features/journal/data/journal_repo.dart';
import 'package:routine_app/features/journal/presentation/journal_view_model.dart';
import 'package:routine_app/features/stats/presentation/stats_view_model.dart';
import 'package:routine_app/features/today/presentation/today_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStorage.init();
  runApp(const RoutineApp());
}

class RoutineApp extends StatefulWidget {
  const RoutineApp({super.key});

  @override
  State<RoutineApp> createState() => _RoutineAppState();
}

class _RoutineAppState extends State<RoutineApp> {
  // The only allowed setState in the app: a dev-only theme switch.
  // Real features will use Provider / ViewModels.
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('ar');

  @override
  void initState() {
    super.initState();
    AppRouter.onToggleTheme = _toggleTheme;
    AppRouter.onToggleLocale = _toggleLocale;
  }

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }
  void _toggleLocale() {
    setState(() {
      _locale = _locale == Locale('ar')
          ? Locale('en')
          : Locale('ar');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TodayViewModel(HabitRepo())),
        ChangeNotifierProvider(
          create: (context) =>
              StatsViewModel(context.read<TodayViewModel>()),
        ),
        ChangeNotifierProvider(create: (_) => JournalViewModel(JournalRepo())),
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,    
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        debugShowCheckedModeBanner: false,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        locale: _locale,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: _themeMode,
      ),
    );
  }
}
