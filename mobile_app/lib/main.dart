import 'package:flutter/material.dart';
import 'screens/login/login_screen.dart';

void main() {
  runApp(const BDDMSApp());
}

class BDDMSApp extends StatelessWidget {
  const BDDMSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}