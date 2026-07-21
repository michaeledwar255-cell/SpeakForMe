import 'package:flutter/material.dart';

void main() {
  runApp(const SpeakForMeApp());
}

class SpeakForMeApp extends StatelessWidget {
  const SpeakForMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpeakForMe',
      debugShowCheckedModeBanner: false,
      home: const Scaffold(
        body: Center(
          child: Text(
            'SpeakForMe',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
