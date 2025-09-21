import 'package:flutter/material.dart';
import 'package:shared_pref/generated/l10n.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _locationEnabled = true;
  bool _biometricEnabled = false;
  double _fontSize = 16.0;
  String _language = 'English';
  String _currency = 'USD';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).settings),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionHeader(S.of(context).preferences),
          _buildSettingsCard([
            _buildSwitchTile(
              icon: Icons.notifications,
              title: S.of(context).notifications,
              subtitle: S.of(context).receivePushNotifications,
              value: _notificationsEnabled,
              onChanged: (value) {
                setState(() {
                  _notificationsEnabled = value;
                });
              },
            ),
            _buildDivider(),
            _buildSwitchTile(
              icon: Icons.dark_mode,
              title: S.of(context).darkMode,
              subtitle: S.of(context).enableDarkTheme,
              value: _darkModeEnabled,
              onChanged: (value) {
                setState(() {
                  _darkModeEnabled = value;
                });
              },
            ),
            _buildDivider(),
            _buildSwitchTile(
              icon: Icons.location_on,
              title: S.of(context).locationServices,
              subtitle: S.of(context).allowLocationAccess,
              value: _locationEnabled,
              onChanged: (value) {
                setState(() {
                  _locationEnabled = value;
                });
              },
            ),
          ]),

          const SizedBox(height: 20),
          _buildSectionHeader(S.of(context).security),
          _buildSettingsCard([
            _buildSwitchTile(
              icon: Icons.fingerprint,
              title: S.of(context).biometricAuthentication,
              subtitle: S.of(context).useFingerprintOrFaceId,
              value: _biometricEnabled,
              onChanged: (value) {
                setState(() {
                  _biometricEnabled = value;
                });
              },
            ),
            _buildDivider(),
            _buildNavigationTile(
              icon: Icons.lock,
              title: S.of(context).changePassword,
              subtitle: S.of(context).updateYourPassword,
              onTap: () {
                _showChangePasswordDialog();
              },
            ),
            _buildDivider(),
            _buildNavigationTile(
              icon: Icons.privacy_tip,
              title: S.of(context).privacySettings,
              subtitle: S.of(context).manageYourPrivacy,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(S.of(context).privacySettingsNotImplemented),
                  ),
                );
              },
            ),
          ]),

          const SizedBox(height: 20),
          _buildSectionHeader(S.of(context).display),
          _buildSettingsCard([
            _buildSliderTile(
              icon: Icons.text_fields,
              title: S.of(context).fontSize,
              subtitle: S.of(context).adjustTextSize,
              value: _fontSize,
              min: 12.0,
              max: 24.0,
              onChanged: (value) {
                setState(() {
                  _fontSize = value;
                });
              },
            ),
            _buildDivider(),
            _buildDropdownTile(
              icon: Icons.language,
              title: S.of(context).language,
              subtitle: S.of(context).selectAppLanguage,
              value: _language,
              items: ['English', 'Spanish', 'French', 'German', 'Chinese'],
              onChanged: (value) {
                setState(() {
                  _language = value!;
                });
              },
            ),
          ]),

          const SizedBox(height: 20),
          _buildSectionHeader(S.of(context).account),
          _buildSettingsCard([
            _buildDropdownTile(
              icon: Icons.attach_money,
              title: S.of(context).currency,
              subtitle: S.of(context).defaultCurrency,
              value: _currency,
              items: ['USD', 'EUR', 'GBP', 'JPY', 'CAD'],
              onChanged: (value) {
                setState(() {
                  _currency = value!;
                });
              },
            ),
            _buildDivider(),
            _buildNavigationTile(
              icon: Icons.backup,
              title: S.of(context).backupAndSync,
              subtitle: S.of(context).backupYourData,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(S.of(context).backupFeatureNotImplemented),
                  ),
                );
              },
            ),
            _buildDivider(),
            _buildNavigationTile(
              icon: Icons.storage,
              title: S.of(context).storage,
              subtitle: S.of(context).manageAppStorage,
              onTap: () {
                _showStorageInfo();
              },
            ),
          ]),

          const SizedBox(height: 20),
          _buildSectionHeader(S.of(context).support),
          _buildSettingsCard([
            _buildNavigationTile(
              icon: Icons.help,
              title: S.of(context).helpAndSupport,
              subtitle: S.of(context).getHelpAndSupport,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(S.of(context).helpCenterNotImplemented),
                  ),
                );
              },
            ),
            _buildDivider(),
            _buildNavigationTile(
              icon: Icons.info,
              title: S.of(context).about,
              subtitle: S.of(context).version,
              onTap: () {
                _showAboutDialog();
              },
            ),
            _buildDivider(),
            _buildNavigationTile(
              icon: Icons.rate_review,
              title: S.of(context).rateApp,
              subtitle: S.of(context).rateUsOnTheStore,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(S.of(context).ratingFeatureNotImplemented),
                  ),
                );
              },
            ),
          ]),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Card(elevation: 2, child: Column(children: children));
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.blue,
      ),
    );
  }

  Widget _buildNavigationTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  Widget _buildSliderTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.blue),
          title: Text(title),
          subtitle: Text(subtitle),
          trailing: Text('${value.round()}px'),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: ((max - min) / 2).round(),
            onChanged: onChanged,
            activeColor: Colors.blue,
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: DropdownButton<String>(
        value: value,
        underline: Container(),
        items: items.map((String item) {
          return DropdownMenuItem<String>(value: item, child: Text(item));
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, indent: 16);
  }

  void _showChangePasswordDialog() {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(S.of(context).changePassword),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: currentPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: S.of(context).currentPassword,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: newPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: S.of(context).newPassword,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: S.of(context).confirmPassword,
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(S.of(context).cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(S.of(context).passwordChangedSuccessfully),
                ),
              );
            },
            child: Text(S.of(context).change),
          ),
        ],
      ),
    );
  }

  void _showStorageInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(S.of(context).storageInfo),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(S.of(context).appSize),
            SizedBox(height: 8),
            Text(S.of(context).cache),
            SizedBox(height: 8),
            Text(S.of(context).documents),
            SizedBox(height: 8),
            Text(S.of(context).total),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(S.of(context).cacheCleared)),
              );
            },
            child: Text(S.of(context).clearCache),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(S.of(context).close),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: S.of(context).sharedPreferencesApp,
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.settings, size: 48),
      children: [Text(S.of(context).flutterAppDescription)],
    );
  }
}
