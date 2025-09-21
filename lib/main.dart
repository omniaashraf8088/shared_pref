import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_pref/Home_screen.dart';

import 'package:shared_pref/generated/l10n.dart';
import 'package:shared_pref/widgets/login_screen.dart';



void main()async{
  SystemChrome.setPreferredOrientations(
    [
      DeviceOrientation.portraitDown,
      DeviceOrientation.portraitUp
    ]
  );
  WidgetsFlutterBinding.ensureInitialized();
  //await SharedPrefHelper.init();
  runApp( SheredPrefApp());
}
class SheredPrefApp extends StatelessWidget {
  const SheredPrefApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.brown,
        
      ),
      locale: const Locale('en'),
       localizationsDelegates: [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: LoginScreen(), 
      debugShowCheckedModeBanner: false,
    );
  }
}