import 'package:flutter/material.dart';

import '../../core/data/communication_items.dart';
import '../../services/text_to_speech_service.dart';
import '../../shared/widgets/action_card.dart';

class BasicNeedsScreen extends StatefulWidget {
  const BasicNeedsScreen({super.key});

  @override
  State<BasicNeedsScreen> createState() => _BasicNeedsScreenState();
}

class _BasicNeedsScreenState extends State<BasicNeedsScreen> {
  final TextToSpeechService tts = TextToSpeechService();

  @override
  void initState() {
    super.initState();
    tts.initialize();
  }

  @override
  void dispose() {
    tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("الاحتياجات الأساسية"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: GridView.builder(
            itemCount: basicNeeds.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1.1,
            ),
            itemBuilder: (context, index) {
              final item = basicNeeds[index];

              return ActionCard(
                icon: item.icon,
                title: item.title,
                onTap: () async {
                  await tts.speak(item.phrase);
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
