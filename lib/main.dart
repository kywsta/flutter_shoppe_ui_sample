import 'package:flutter/material.dart';
import 'package:flutter_shoppe_ui_sample/screens/landing_page.dart';
import 'package:flutter_shoppe_ui_sample/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: LandingPage(),
    );
  }
}
