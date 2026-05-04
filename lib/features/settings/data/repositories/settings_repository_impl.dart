import '../../../../core/constants/app_constants.dart';
import '../../../../core/storage/preferences.dart';
import '../../domain/entities/app_locale.dart';
import '../../domain/entities/app_theme_mode.dart';
import '../../domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._prefs);

  final Preferences _prefs;

  @override
  AppThemeMode getThemeMode() =>
      AppThemeModeX.fromCode(_prefs.getString(AppConstants.prefsKeyThemeMode));

  @override
  Future<void> setThemeMode(AppThemeMode mode) =>
      _prefs.setString(AppConstants.prefsKeyThemeMode, mode.code);

  @override
  AppLocale getLocale() =>
      AppLocaleX.fromCode(_prefs.getString(AppConstants.prefsKeyLocale));

  @override
  Future<void> setLocale(AppLocale locale) =>
      _prefs.setString(AppConstants.prefsKeyLocale, locale.code);
}
