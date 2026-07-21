import 'package:flutter/material.dart';

import 'theme.dart';
import '../features/splash/splash_screen.dart';

class SpeakForMeApp extends StatelessWidget {
  const SpeakForMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpeakForMe',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,

        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),

        useMaterial3: true,
      ),

      home: const SplashScreen(),
    );
  }
}
