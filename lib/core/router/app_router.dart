import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:routine_app/core/router/app_shell.dart';
import 'package:routine_app/features/habits/presentation/add_habit_screen.dart';
import 'package:routine_app/features/habits/presentation/edit_habit_screen.dart';
import 'package:routine_app/features/habits/presentation/habit_details_screen.dart';
import 'package:routine_app/features/journal/presentation/journal_screen.dart';
import 'package:routine_app/features/setting/presentation/appearance_screen.dart';
import 'package:routine_app/features/setting/presentation/language_screen.dart';
import 'package:routine_app/features/setting/presentation/settings_screen.dart';
import 'package:routine_app/features/stats/presentation/stats_heatmap_screen.dart';
import 'package:routine_app/features/stats/presentation/stats_screen.dart';
import 'package:routine_app/features/today/presentation/today_screen.dart';

abstract final class AppRoutes {
  static const String today = '/today';
  static const String journal = '/journal';
  static const String stats = '/stats';
  static const String settings = '/settings';
  static const String addHabit = '$today/add';
  static String habitDetails(String habitId) => '$today/habit/$habitId';
  static String habitEdit(String habitId) => '$today/habit/$habitId/edit';
  static const String statsHeatmap = '$stats/heatmap';
    static const String settingsAppearance = '$settings/appearance';
  static const String settingsLanguage = '$settings/language';
}

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.today,
    routes: [
      StatefulShellRoute.indexedStack(
        builder:
            (
              BuildContext context,
              GoRouterState state,
              StatefulNavigationShell navigationShell,
            ) {
              return AppShell(navigationShell: navigationShell);
            },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.today,
                builder: (BuildContext context, GoRouterState state) =>
                    const TodayScreen(),
                routes: <RouteBase>[
                  GoRoute(
                    path: 'add',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (BuildContext context, GoRouterState state) =>
                        const AddHabitScreen(),
                  ),
                  GoRoute(
                    path: 'habit/:id',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (BuildContext context, GoRouterState state) =>
                        HabitDetailsScreen(
                          habitId: state.pathParameters['id']!,
                        ),
                    routes: <RouteBase>[
                      GoRoute(
                        path: 'edit',
                        parentNavigatorKey: _rootNavigatorKey,
                        builder: (BuildContext context, GoRouterState state) =>
                            EditHabitScreen(
                              habitId: state.pathParameters['id']!,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.journal,
                builder: (BuildContext context, GoRouterState state) =>
                    const JournalScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.stats,
                builder: (BuildContext context, GoRouterState state) =>
                    const StatsScreen(),
                routes: <RouteBase>[
                  GoRoute(
                    path: 'heatmap',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (BuildContext context, GoRouterState state) =>
                        const StatsHeatmapScreen(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
                            GoRoute(
                path: AppRoutes.settings,
                builder: (BuildContext context, GoRouterState state) =>
                    const SettingsScreen(),
                routes: <RouteBase>[
                  GoRoute(
                    path: 'appearance',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (BuildContext context, GoRouterState state) =>
                        const AppearanceScreen(),
                  ),
                  GoRoute(
                    path: 'language',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (BuildContext context, GoRouterState state) =>
                        const LanguageScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
