import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefHelper {
  static const String nameKey = 'user_name';
  static const String ageKey = 'user_age';
  static const String cityKey = 'user_city';
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }
  Future<void> saveUserData(String name, int age, String city) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(nameKey, name);
    await prefs.setInt(ageKey, age);
    await prefs.setString(cityKey, city);
  }
  Future<Map<String, dynamic>> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    String? name = prefs.getString(nameKey);
    int? age = prefs.getInt(ageKey);
    String? city = prefs.getString(cityKey);
    return {'name': name, 'age': age, 'city': city};
  }
  Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(nameKey);
    await prefs.remove(ageKey);
    await prefs.remove(cityKey);
  }
}

