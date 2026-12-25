import 'dart:convert';

import 'package:hive_ce/hive_ce.dart';
import 'package:routine_app/core/storage/app_storage.dart';
import 'package:routine_app/features/setting/domain/app_settings.dart';

class SettingsRepo {
  SettingsRepo({Box<String>? settingsBox})
    : _settingsBox = settingsBox ?? Hive.box<String>(AppStorage.settingsBoxName);

  final Box<String> _settingsBox;

  static const String _settingsKey = 'app_settings';

  AppSettings getSettings() {
    final raw = _settingsBox.get(_settingsKey);
    if (raw == null) return const AppSettings();
    return AppSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveSettings(AppSettings settings) async {
    await _settingsBox.put(_settingsKey, jsonEncode(settings.toJson()));
  }
}