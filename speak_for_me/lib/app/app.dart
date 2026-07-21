import 'package:flutter/material.dart';
import '../features/splash/splash_screen.dart';

class SpeakForMeApp extends StatelessWidget {
  const SpeakForMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpeakForMe',
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
