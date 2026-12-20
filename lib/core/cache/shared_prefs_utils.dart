import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsUtils {
  static late final SharedPreferences _prefs;

  static const String tokenKey = 'token';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<bool> saveData({required String key, required dynamic value}) async {
    if (value is String) {
      return await _prefs.setString(key, value);
    } else if (value is int) {
      return await _prefs.setInt(key, value);
    } else if (value is double) {
      return await _prefs.setDouble(key, value);
    } else if (value is bool) {
      return await _prefs.setBool(key, value);
    } else if (value is List<String>) {
      return await _prefs.setStringList(key, value);
    }

    throw ArgumentError('Unsupported SharedPreferences value type');
  }

  Object? getData({required String key}) {
    return _prefs.get(key);
  }

  Future<bool> removeData({required String key}) async {
    return await _prefs.remove(key);
  }

  // Token
  String? get token => _prefs.getString(tokenKey);

  bool get isLoggedIn => token != null && token!.isNotEmpty;

  Future<bool> saveToken(String token) async {
    return await _prefs.setString(tokenKey, token);
  }

  Future<bool> clearToken() async {
    return await _prefs.remove(tokenKey);
  }
}
