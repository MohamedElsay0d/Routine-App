enum AppThemeMode { system, light, dark }

enum AppLanguage { system, english, arabic }

class AppSettings {
  const AppSettings({
    this.themeMode = AppThemeMode.system,
    this.language = AppLanguage.arabic,
  });

  final AppThemeMode themeMode;
  final AppLanguage language;

  AppSettings copyWith({
    AppThemeMode? themeMode,
    AppLanguage? language,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'themeMode': themeMode.name,
      'language': language.name,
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
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AppSettings &&
            other.themeMode == themeMode &&
            other.language == language;
  }

  @override
  int get hashCode => Object.hash(themeMode, language);

  @override
  String toString() => 'AppSettings(${themeMode.name}, ${language.name})';
}
