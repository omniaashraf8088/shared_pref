import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettings extends ChangeNotifier {
  String _currentTheme = 'light';
  String _currentLanguage = 'en';

  String get currentTheme => _currentTheme;
  String get currentLanguage => _currentLanguage;

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _currentTheme = prefs.getString('theme') ?? 'light';
    _currentLanguage = prefs.getString('language') ?? 'en';
    print(
      'AppSettings: Loaded theme: $_currentTheme, language: $_currentLanguage',
    );
    notifyListeners();
  }

  Future<void> setTheme(String theme) async {
    print('AppSettings: Setting theme to: $theme');
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', theme);
    _currentTheme = theme;
    print('AppSettings: Current theme is now: $_currentTheme');
    notifyListeners();
  }

  Future<void> setLanguage(String language) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', language);
    _currentLanguage = language;
    notifyListeners();
  }
}
