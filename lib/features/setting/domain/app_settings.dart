enum AppThemeMode { system, light, dark }

enum AppLanguage { system, english, arabic }

class AppSettings {
  const AppSettings({
    this.themeMode = AppThemeMode.system,
    this.language = AppLanguage.arabic,
    this.remindersEnabled = false,
  });

  final AppThemeMode themeMode;
  final AppLanguage language;
  final bool remindersEnabled;

  AppSettings copyWith({
    AppThemeMode? themeMode,
    AppLanguage? language,
    bool? remindersEnabled,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
      remindersEnabled: remindersEnabled ?? this.remindersEnabled,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'themeMode': themeMode.name,
      'language': language.name,
      'remindersEnabled': remindersEnabled,
    };
  }

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    return AppSettings(
      themeMode: AppThemeMode.values.firstWhere(
        (value) => value.name == json['themeMode'],
        orElse: () => AppThemeMode.system,
      ),
      language: AppLanguage.values.firstWhere(
        (value) => value.name == json['language'],
        orElse: () => AppLanguage.arabic,
      ),
      remindersEnabled: json['remindersEnabled'] as bool? ?? false,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AppSettings &&
            other.themeMode == themeMode &&
            other.language == language &&
            other.remindersEnabled == remindersEnabled;
  }

  @override
  int get hashCode => Object.hash(themeMode, language, remindersEnabled);

  @override
  String toString() =>
      'AppSettings(${themeMode.name}, ${language.name}, reminders: $remindersEnabled)';
}