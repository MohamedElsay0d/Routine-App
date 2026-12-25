import 'package:flutter/material.dart';
import 'package:routine_app/features/setting/data/settings_repo.dart';
import 'package:routine_app/features/setting/domain/app_settings.dart';

class SettingsViewModel extends ChangeNotifier {
  SettingsViewModel(this._repo) : _settings = _repo.getSettings();

  final SettingsRepo _repo;
  AppSettings _settings;

  AppSettings get settings => _settings;

  ThemeMode get themeMode => switch (_settings.themeMode) {
    AppThemeMode.system => ThemeMode.system,
    AppThemeMode.light => ThemeMode.light,
    AppThemeMode.dark => ThemeMode.dark,
  };

  /// null = يتبع لغة الجهاز.
  Locale? get locale => switch (_settings.language) {
    AppLanguage.system => null,
    AppLanguage.english => const Locale('en'),
    AppLanguage.arabic => const Locale('ar'),
  };

  bool get remindersEnabled => _settings.remindersEnabled;

  Future<void> setThemeMode(AppThemeMode mode) async {
    if (mode == _settings.themeMode) return;
    _settings = _settings.copyWith(themeMode: mode);
    notifyListeners();
    await _repo.saveSettings(_settings);
  }

  Future<void> setLanguage(AppLanguage language) async {
    if (language == _settings.language) return;
    _settings = _settings.copyWith(language: language);
    notifyListeners();
    await _repo.saveSettings(_settings);
  }

  Future<void> setRemindersEnabled(bool enabled) async {
    if (enabled == _settings.remindersEnabled) return;
    _settings = _settings.copyWith(remindersEnabled: enabled);
    notifyListeners();
    await _repo.saveSettings(_settings);
  }
}