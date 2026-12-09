import 'package:flutter/material.dart';
import 'helpers/app_theme.dart';
import 'ui/splash_page.dart';

void main() {
  runApp(const ForestaApp());
}

class ForestaApp extends StatelessWidget {
  const ForestaApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foresta Adventure',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const SplashPage(),
    );
  }
}
