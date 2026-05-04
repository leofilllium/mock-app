class AppConstants {
  const AppConstants._();

  static const int mockMinLatencyMs = 600;
  static const int mockMaxLatencyJitterMs = 800;

  static const double mockFailureRate = 0.10;

  static const int minPasswordLength = 6;

  static const String storageKeyAccessToken = 'auth.access_token';
  static const String storageKeyRefreshToken = 'auth.refresh_token';
  static const String storageKeyUserId = 'auth.user_id';
  static const String storageKeyTokenExpiry = 'auth.token_expiry';

  static const String prefsKeyThemeMode = 'settings.theme_mode';
  static const String prefsKeyLocale = 'settings.locale';
}
