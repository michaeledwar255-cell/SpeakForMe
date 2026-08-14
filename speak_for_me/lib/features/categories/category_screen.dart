import 'package:flutter/material.dart';

import '../../core/models/communication_item.dart';
import '../../services/app_settings_service.dart';
import '../../services/text_to_speech_service.dart';
import '../../shared/widgets/action_card.dart';

class CategoryScreen extends StatefulWidget {
  final String title;
  final List<CommunicationItem> items;

  const CategoryScreen({super.key, required this.title, required this.items});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final TextToSpeechService tts = TextToSpeechService();

  final AppSettingsService settings = AppSettingsService.instance;

  @override
  void initState() {
    super.initState();

    settings.load();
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
      appBar: AppBar(title: Text(widget.title), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
          child: LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = 2;

              if (constraints.maxWidth >= 700) {
                crossAxisCount = 3;
              }

              const spacing = 12.0;

              final cardWidth =
                  (constraints.maxWidth - (crossAxisCount - 1) * spacing) /
                  crossAxisCount;

              final cardHeight =
                  (constraints.maxHeight - ((4 - 1) * spacing)) / 4;

              return GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.items.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: spacing,
                  mainAxisSpacing: spacing,
                  childAspectRatio: cardWidth / cardHeight,
                ),
                itemBuilder: (context, index) {
                  final item = widget.items[index];

                  return ActionCard(
                    icon: item.icon,
                    title: item.title,
                    onTap: () async {
                      await tts.speak(item.phrase);
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
