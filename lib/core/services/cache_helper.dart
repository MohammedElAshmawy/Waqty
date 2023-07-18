import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static late SharedPreferences sharedPreferences;

  static init() async {
    ///save in services locator
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static Future<bool> setDataInShared(
      {required String key, required dynamic value}) async {
    if (value is int) {
      return sharedPreferences.setInt(key, value);
    }
    if (value is String) {
      return sharedPreferences.setString(key, value);
    }
    if (value is bool) {
      return sharedPreferences.setBool(key, value);
    }
    return sharedPreferences.setDouble(key, value);
  }

  static bool? getBoolDataFromShared(String key) {
    return sharedPreferences.getBool(key);
  }

  static int? getIntDataFromShared(String key) {
    return sharedPreferences.getInt(key);
  }

  static String? getStringDataFromShared(String key) {
    return sharedPreferences.getString(key);
  }

  static double? getDoubleDataFromShared(String key) {
    return sharedPreferences.getDouble(key);
  }

  static Future<bool> removeDataFromShared(String key) {
    return sharedPreferences.remove(key);
  }
}
