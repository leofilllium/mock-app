enum AppLocale { en, ru, uz }

extension AppLocaleX on AppLocale {
  String get code => name;

  static AppLocale fromCode(String? code) => AppLocale.values.firstWhere(
    (l) => l.code == code,
    orElse: () => AppLocale.en,
  );
}
