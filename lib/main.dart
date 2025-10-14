import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_pref/Home_screen.dart';
import 'package:shared_pref/generated/l10n.dart';
import 'package:shared_pref/widgets/login_screen.dart';
import 'package:shared_pref/global_settings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);

  //await SharedPrefHelper.init();
  runApp(const SheredPrefApp());
}

class SheredPrefApp extends StatefulWidget {
  const SheredPrefApp({super.key});

  @override
  State<SheredPrefApp> createState() => _SheredPrefAppState();
}

class _SheredPrefAppState extends State<SheredPrefApp> {
  String? _previousLanguage;

  @override
  void initState() {
    super.initState();
    appSettings.loadSettings();
    _previousLanguage = appSettings.currentLanguage;

    appSettings.addListener(() {
      // Check if language changed
      if (_previousLanguage != appSettings.currentLanguage) {
        _previousLanguage = appSettings.currentLanguage;
        // Force a complete app restart for language change
        _restartApp();
      } else {
        // Just rebuild for theme changes
        setState(() {});
      }
    });
  }

  void _restartApp() {
    setState(() {
      // This will rebuild the entire MaterialApp with new locale
    });
  }

  @override
  void dispose() {
    appSettings.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      key: ValueKey(
        appSettings.currentLanguage + appSettings.currentTheme,
      ), // Force rebuild on change
      theme: _getLightTheme(),
      darkTheme: _getDarkTheme(),
      themeMode: _getThemeMode(),
      locale: Locale(appSettings.currentLanguage),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: const LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }

  ThemeData _getLightTheme() {
    return ThemeData(
      primarySwatch: Colors.brown,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.brown,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      cardTheme: const CardThemeData(color: Colors.white, elevation: 2),
    );
  }

  ThemeData _getDarkTheme() {
    return ThemeData(
      primarySwatch: Colors.brown,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.brown,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: Colors.grey.shade900,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.brown.shade800,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      cardTheme: CardThemeData(color: Colors.grey.shade800, elevation: 2),
    );
  }

  ThemeMode _getThemeMode() {
    final currentTheme = appSettings.currentTheme;
    print('Main: Current theme from appSettings: $currentTheme');

    switch (currentTheme) {
      case 'light':
        print('Main: Returning ThemeMode.light');
        return ThemeMode.light;
      case 'dark':
        print('Main: Returning ThemeMode.dark');
        return ThemeMode.dark;
      case 'system':
        print('Main: Returning ThemeMode.system');
        return ThemeMode.system;
      default:
        print('Main: Unknown theme "$currentTheme", defaulting to light');
        return ThemeMode.light;
    }
  }
}
