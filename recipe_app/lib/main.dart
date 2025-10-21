import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(CookifyApp());
}

class CookifyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cookify',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: LoginScreen(),
    );
  }
}
