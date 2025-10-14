import 'package:flutter/material.dart';
import 'package:shared_pref/generated/l10n.dart';
import 'package:shared_pref/widgets/profile_widget.dart';
import 'package:shared_pref/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_pref/widgets/custom_app_bar.dart';
import 'package:shared_pref/widgets/custom_drawer.dart';
import 'package:shared_pref/widgets/welcome_section.dart';
import 'package:shared_pref/widgets/quick_actions_grid.dart';
import 'package:shared_pref/widgets/dialog_helper.dart';
import 'package:shared_pref/global_settings.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _currentTheme = 'light';
  String _currentLanguage = 'en';
  String _userName = 'User';
  String _userEmail = 'user@example.com';
  late VoidCallback _settingsListener;

  @override
  void initState() {
    super.initState();
    _loadUserPreferences();

    // Create and store the listener
    _settingsListener = () {
      if (mounted) {
        setState(() {
          _currentTheme = appSettings.currentTheme; 
          _currentLanguage = appSettings.currentLanguage;
        });
      }
    };

    // Listen to global settings changes
    appSettings.addListener(_settingsListener);
  }

  @override
  void dispose() {
    // Remove listener to prevent memory leaks
    appSettings.removeListener(_settingsListener);
    super.dispose();
  }

  Future<void> _loadUserPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _currentTheme = prefs.getString('theme') ?? 'light';
      _currentLanguage = prefs.getString('language') ?? 'en';
      _userName = prefs.getString('userName') ?? 'User';
      _userEmail = prefs.getString('userEmail') ?? 'user@example.com';
    });
  }

  Future<void> _saveTheme(String theme) async {
    await appSettings.setTheme(theme);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', theme);
    setState(() {
      _currentTheme = theme;
    });
  }

  Future<void> _saveLanguage(String language) async {
    await appSettings.setLanguage(language);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', language);
    setState(() {
      _currentLanguage = language;
    });
  }

  void _showThemeDialog() {
    print('_showThemeDialog called');
    DialogHelper.showThemeDialog(
      context,
      currentTheme: _currentTheme,
      onThemeChanged: _saveTheme,
    );
  }

  void _showLanguageDialog() {
    DialogHelper.showLanguageDialog(
      context,
      currentLanguage: _currentLanguage,
      onLanguageChanged: _saveLanguage,
    );
  }

  void _navigateToProfileScreen() {
    print('_navigateToProfileScreen called');
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProfileScreen(age: 25, statusType: 1),
      ),
    );
  }

  void _showAboutDialog() {
    DialogHelper.showAboutDialog(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        onThemeTap: _showThemeDialog,
        onLanguageTap: _showLanguageDialog,
      ),
      drawer: CustomDrawer(
        userName: _userName,
        userEmail: _userEmail,
        currentTheme: _currentTheme,
        currentLanguage: _currentLanguage,
        onProfileTap: _navigateToProfileScreen,
        onFavoritesTap: () {
          // Navigate to favorites screen
        },
        onHistoryTap: () {
          // Navigate to history screen
        },
        onThemeTap: _showThemeDialog,
        onLanguageTap: _showLanguageDialog,
        onSettingsTap: _navigateToProfileScreen,
        onAboutTap: _showAboutDialog,
        getLanguageName: _getLanguageName,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const WelcomeSection(),
            const SizedBox(height: 24),
            Expanded(
              child: QuickActionsGrid(
                onProfileTap: _navigateToProfileScreen,
                onSettingsTap: _navigateToProfileScreen,
                onFavoritesTap: () {
                  // Navigate to favorites screen
                },
                onHistoryTap: () {
                  // Navigate to history screen
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add functionality here
        },
        backgroundColor: Colors.brown,
        child: const Icon(Icons.add),
      ),
    );
  }

  String _getLanguageName(String code) {
    switch (code) {
      case 'en':
        return S.of(context).english;
      case 'ar':
        return S.of(context).arabic;
      case 'fr':
        return S.of(context).french;
      default:
        return S.of(context).english;
    }
  }
}
