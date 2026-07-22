import 'package:flutter/material.dart';

import '../../core/data/communication_items.dart';
import '../../services/text_to_speech_service.dart';
import '../../shared/widgets/action_card.dart';

class AdditionalNeedsScreen extends StatefulWidget {
  const AdditionalNeedsScreen({super.key});

  @override
  State<AdditionalNeedsScreen> createState() => _AdditionalNeedsScreenState();
}

class _AdditionalNeedsScreenState extends State<AdditionalNeedsScreen> {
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
        title: const Text("الاحتياجات الإضافية"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: additionalNeeds.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, index) {
            final item = additionalNeeds[index];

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
    );
  }
}
