import 'package:hive_ce_flutter/hive_flutter.dart';

abstract class AppStorage {
  static const String habitBoxName = 'habits';
  static const String habitLogsBox = 'habit_logs';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(habitBoxName);
    await Hive.openBox<String>(habitLogsBox);
  }
}
