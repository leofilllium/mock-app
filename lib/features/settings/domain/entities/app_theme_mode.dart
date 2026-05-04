enum AppThemeMode { system, light, dark }

extension AppThemeModeX on AppThemeMode {
  String get code => name;

  static AppThemeMode fromCode(String? code) => AppThemeMode.values.firstWhere(
    (m) => m.code == code,
    orElse: () => AppThemeMode.system,
  );
}
