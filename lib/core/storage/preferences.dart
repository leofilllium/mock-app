import 'package:shared_preferences/shared_preferences.dart';

abstract class Preferences {
  Future<void> setString(String key, String value);
  String? getString(String key);
  Future<void> remove(String key);
}

class PreferencesImpl implements Preferences {
  PreferencesImpl(this._prefs);

  final SharedPreferences _prefs;

  @override
  String? getString(String key) => _prefs.getString(key);

  @override
  Future<void> setString(String key, String value) =>
      _prefs.setString(key, value);

  @override
  Future<void> remove(String key) async {
    await _prefs.remove(key);
  }
}
