import 'package:flutter/material.dart';
import 'package:routine_app/core/storage/app_storage.dart';
import 'package:routine_app/core/theme/app_theme.dart';
import 'package:routine_app/features/dev/kitchen_sink_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized;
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

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Routine',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: KitchenSinkScreen(onToggleTheme: _toggleTheme),
    );
  }
}
