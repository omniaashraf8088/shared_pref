import 'package:flutter/material.dart';
import 'package:shared_pref/Home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextFormField(),
          TextFormField(),
          TextFormField(),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => HomeScreen()));
            },
            child: Text('Start'),
          ),
        ],
      ),
    );
  }
}
