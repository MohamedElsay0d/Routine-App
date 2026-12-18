import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:routine_app/core/router/app_router.dart';
import 'package:routine_app/core/storage/app_storage.dart';
import 'package:routine_app/core/theme/app_theme.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';
import 'package:routine_app/features/habits/data/habit_repo.dart';
import 'package:routine_app/features/habits/domain/habit_model.dart';
import 'package:routine_app/features/today/presentation/today_screen.dart';
import 'package:routine_app/features/today/presentation/today_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStorage.init();
  // TODO: will removed after Adding Habits 
  /*
  final repo = HabitRepo();
  if (repo.getHabits().isEmpty) {
    final base = DateTime.now().toUtc();
    final demoHabits = <HabitModel>[
      HabitModel(
        id: 'demo-1',
        title: 'Morning walk',
        icon: HabitIcon.walk,
        accentIndex: 4,
        weekDays: const <int>{1, 2, 3, 4, 5, 6, 7},
        createdAt: base,
      ),
      HabitModel(
        id: 'demo-2',
        title: 'Read 20 pages',
        icon: HabitIcon.reading,
        accentIndex: 3,
        weekDays: const <int>{1, 2, 3, 4, 5, 6, 7},
        createdAt: base.add(const Duration(seconds: 1)),
      ),
      HabitModel(
        id: 'demo-3',
        title: 'Drink water',
        icon: HabitIcon.water,
        accentIndex: 2,
        weekDays: const <int>{1, 2, 3, 4, 5, 6, 7},
        createdAt: base.add(const Duration(seconds: 2)),
      ),
      HabitModel(
        id: 'demo-4',
        title: 'Meditate 10 min',
        icon: HabitIcon.meditation,
        accentIndex: 1,
        weekDays: const <int>{1, 2, 3, 4, 5, 6, 7},
        createdAt: base.add(const Duration(seconds: 3)),
      ),
      HabitModel(
        id: 'demo-5',
        title: 'No sugar',
        icon: HabitIcon.healthyEating,
        accentIndex: 0,
        weekDays: const <int>{1, 2, 3, 4, 5, 6, 7},
        createdAt: base.add(const Duration(seconds: 4)),
      ),
    ];

    for (final habit in demoHabits) {
      await repo.addHabit(habit);
    }
    for (final id in <String>['demo-1', 'demo-2', 'demo-3']) {
      await repo.setCompleted(habitId: id, date: base, completed: true);
    }
  }
  */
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
    return ChangeNotifierProvider(
      create: (_) => TodayViewModel(HabitRepo()),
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
