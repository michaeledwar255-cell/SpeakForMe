import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 3500), () {
      if (!mounted) return;

      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const HomeScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Icon(
                  Icons.record_voice_over_rounded,
                  size: 90,
                  color: Colors.blue,
                )
                .animate()
                .fadeIn(duration: 600.ms)
                .scale(begin: const Offset(.9, .9)),

            const SizedBox(height: 25),

            const Text(
              "SpeakForMe",

              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 18),

            const Text(
              "لأن لكل إنسان صوتًا يستحق أن يُسمع",

              textAlign: TextAlign.center,

              style: TextStyle(fontSize: 16),
            ).animate().fadeIn(delay: 800.ms),

            const SizedBox(height: 8),

            const Text(
              "Because every voice deserves to be heard.",

              textAlign: TextAlign.center,

              style: TextStyle(color: Colors.grey, fontSize: 14),
            ).animate().fadeIn(delay: 1000.ms),
          ],
        ),
      ),
    );
  }
}
