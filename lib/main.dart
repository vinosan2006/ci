import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'screens/login/login_screen.dart';

void main() {
  runApp(const CityEyeApp());
}

class CityEyeApp extends StatelessWidget {
  const CityEyeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CityEye AI',
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}