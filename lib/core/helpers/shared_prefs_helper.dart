import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  SharedPrefsHelper._();

  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static SharedPreferences get _p {
    final p = _prefs;
    if (p == null) {
      throw StateError('call SharedPrefsHelper.init() in main first');
    }
    return p;
  }

  static Future<bool> setString(String key, String value) =>
      _p.setString(key, value);

  static String? getString(String key) => _p.getString(key);

  static Future<bool> remove(String key) => _p.remove(key);
}
