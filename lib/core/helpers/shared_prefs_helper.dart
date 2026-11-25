import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  static SharedPreferences? _prefs;

  void init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }
}
