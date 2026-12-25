import 'package:hive_ce_flutter/hive_flutter.dart';

abstract class AppStorage {
  static const String habitsBoxName = 'habits';
  static const String habitLogsBox = 'habit_logs';
  static const String journalBoxName = 'journal';
  static const String settingsBoxName = 'settings';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(habitsBoxName);
    await Hive.openBox<String>(habitLogsBox);
    await Hive.openBox<String>(journalBoxName);
    await Hive.openBox<String>(settingsBoxName);
  }
}