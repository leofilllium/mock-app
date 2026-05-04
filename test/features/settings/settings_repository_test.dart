import 'package:flutter_test/flutter_test.dart';
import 'package:mock_app/core/storage/preferences.dart';
import 'package:mock_app/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:mock_app/features/settings/domain/entities/app_locale.dart';
import 'package:mock_app/features/settings/domain/entities/app_theme_mode.dart';

class _InMemoryPrefs implements Preferences {
  final Map<String, String> _store = {};

  @override
  String? getString(String key) => _store[key];

  @override
  Future<void> remove(String key) async {
    _store.remove(key);
  }

  @override
  Future<void> setString(String key, String value) async {
    _store[key] = value;
  }
}

void main() {
  late SettingsRepositoryImpl repository;
  late _InMemoryPrefs prefs;

  setUp(() {
    prefs = _InMemoryPrefs();
    repository = SettingsRepositoryImpl(prefs);
  });

  test('defaults to system theme + en locale when nothing stored', () {
    expect(repository.getThemeMode(), AppThemeMode.system);
    expect(repository.getLocale(), AppLocale.en);
  });

  test('round-trips theme & locale via prefs', () async {
    await repository.setThemeMode(AppThemeMode.dark);
    await repository.setLocale(AppLocale.uz);
    expect(repository.getThemeMode(), AppThemeMode.dark);
    expect(repository.getLocale(), AppLocale.uz);
  });
}
