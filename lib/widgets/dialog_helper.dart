import 'package:flutter/material.dart';
import 'package:shared_pref/generated/l10n.dart';

class DialogHelper {
  static void showThemeDialog(
    BuildContext context, {
    required String currentTheme,
    required Function(String) onThemeChanged,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(S.of(context).chooseTheme),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildThemeOption(
                context,
                title: S.of(context).light,
                value: 'light',
                groupValue: currentTheme,
                onChanged: onThemeChanged,
              ),
              _buildThemeOption(
                context,
                title: S.of(context).dark,
                value: 'dark',
                groupValue: currentTheme,
                onChanged: onThemeChanged,
              ),
              _buildThemeOption(
                context,
                title: S.of(context).system,
                value: 'system',
                groupValue: currentTheme,
                onChanged: onThemeChanged,
              ),
            ],
          ),
        );
      },
    );
  }

  static void showLanguageDialog(
    BuildContext context, {
    required String currentLanguage,
    required Function(String) onLanguageChanged,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(S.of(context).chooseLanguage),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLanguageOption(
                context,
                title: S.of(context).english,
                value: 'en',
                groupValue: currentLanguage,
                onChanged: onLanguageChanged,
              ),
              _buildLanguageOption(
                context,
                title: S.of(context).arabic,
                value: 'ar',
                groupValue: currentLanguage,
                onChanged: onLanguageChanged,
              ),
              _buildLanguageOption(
                context,
                title: S.of(context).french,
                value: 'fr',
                groupValue: currentLanguage,
                onChanged: onLanguageChanged,
              ),
            ],
          ),
        );
      },
    );
  }

  static void showProfileDialog(
    BuildContext context, {
    required String currentName,
    required String currentEmail,
    required Function(String, String) onSave,
  }) {
    final nameController = TextEditingController(text: currentName);
    final emailController = TextEditingController(text: currentEmail);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(S.of(context).editProfile),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: S.of(context).name,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: S.of(context).email,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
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
                onSave(nameController.text, emailController.text);
                Navigator.pop(context);
              },
              child: Text(S.of(context).save),
            ),
          ],
        );
      },
    );
  }

  static void showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(S.of(context).aboutApp),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.of(context).sharedPreferencesDemo),
              const SizedBox(height: 8),
              Text(S.of(context).version),
              const SizedBox(height: 8),
              Text(S.of(context).appDescription),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(S.of(context).ok),
            ),
          ],
        );
      },
    );
  }

  static Widget _buildThemeOption(
    BuildContext context, {
    required String title,
    required String value,
    required String groupValue,
    required Function(String) onChanged,
  }) {
    return RadioListTile<String>(
      title: Text(title),
      value: value,
      groupValue: groupValue,
      onChanged: (selectedValue) {
        if (selectedValue != null) {
          onChanged(selectedValue);
          Navigator.pop(context);
        }
      },
    );
  }

  static Widget _buildLanguageOption(
    BuildContext context, {
    required String title,
    required String value,
    required String groupValue,
    required Function(String) onChanged,
  }) {
    return RadioListTile<String>(
      title: Text(title),
      value: value,
      groupValue: groupValue,
      onChanged: (selectedValue) {
        if (selectedValue != null) {
          onChanged(selectedValue);
          Navigator.pop(context);
        }
      },
    );
  }
}
