import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

class UniSportApp extends StatelessWidget {
  const UniSportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HarakatdaHayot',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}
