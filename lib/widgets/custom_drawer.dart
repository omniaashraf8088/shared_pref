import 'package:flutter/material.dart';
import 'package:shared_pref/generated/l10n.dart';

class CustomDrawer extends StatelessWidget {
  final String userName;
  final String userEmail;
  final String currentTheme;
  final String currentLanguage;
  final VoidCallback onProfileTap;
  final VoidCallback onFavoritesTap;
  final VoidCallback onHistoryTap;
  final VoidCallback onThemeTap;
  final VoidCallback onLanguageTap;
  final VoidCallback onSettingsTap;
  final VoidCallback onAboutTap;
  final String Function(String) getLanguageName;

  const CustomDrawer({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.currentTheme,
    required this.currentLanguage,
    required this.onProfileTap,
    required this.onFavoritesTap,
    required this.onHistoryTap,
    required this.onThemeTap,
    required this.onLanguageTap,
    required this.onSettingsTap,
    required this.onAboutTap,
    required this.getLanguageName,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          _buildDrawerHeader(context),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildNavigationSection(context),
                const Divider(),
                _buildPreferencesSection(context),
                const Divider(),
                _buildSettingsSection(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader(BuildContext context) {
    return UserAccountsDrawerHeader(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.brown.shade400, Colors.brown.shade700],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      currentAccountPicture: CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(Icons.person, size: 40, color: Colors.brown),
      ),
      accountName: Text(
        userName,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      accountEmail: Text(userEmail),
      onDetailsPressed: onProfileTap,
    );
  }

  Widget _buildNavigationSection(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.home, color: Colors.brown),
          title: Text(S.of(context).home),
          onTap: () => Navigator.pop(context),
        ),
        ListTile(
          leading: const Icon(Icons.person, color: Colors.green),
          title: Text(S.of(context).profile),
          onTap: () {
            Navigator.pop(context);
            onProfileTap();
          },
        ),
        ListTile(
          leading: const Icon(Icons.favorite, color: Colors.red),
          title: Text(S.of(context).favorites),
          onTap: () {
            Navigator.pop(context);
            onFavoritesTap();
          },
        ),
        ListTile(
          leading: const Icon(Icons.history, color: Colors.purple),
          title: Text(S.of(context).history),
          onTap: () {
            Navigator.pop(context);
            onHistoryTap();
          },
        ),
      ],
    );
  }

  Widget _buildPreferencesSection(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.palette, color: Colors.orange),
          title: Text(S.of(context).theme),
          subtitle: Text('Current: ${currentTheme.toUpperCase()}'),
          onTap: () {
            Navigator.pop(context);
            onThemeTap();
          },
        ),
        ListTile(
          leading: const Icon(Icons.language, color: Colors.blue),
          title: Text(S.of(context).language),
          subtitle: Text('Current: ${getLanguageName(currentLanguage)}'),
          onTap: () {
            Navigator.pop(context);
            onLanguageTap();
          },
        ),
      ],
    );
  }

  Widget _buildSettingsSection(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.settings, color: Colors.grey),
          title: Text(S.of(context).settings),
          onTap: () {
            Navigator.pop(context);
            onSettingsTap();
          },
        ),
        ListTile(
          leading: const Icon(Icons.info, color: Colors.grey),
          title: Text(S.of(context).about),
          onTap: () {
            Navigator.pop(context);
            onAboutTap();
          },
        ),
      ],
    );
  }
}
