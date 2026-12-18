import 'package:hive_ce_flutter/hive_flutter.dart';

abstract class AppStorage {
  static const String habitsBoxName = 'habits';
  static const String habitLogsBox = 'habit_logs';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(habitsBoxName);
    await Hive.openBox<String>(habitLogsBox);
  }
}
