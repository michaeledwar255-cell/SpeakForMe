import 'package:flutter/material.dart';

import '../../core/models/communication_item.dart';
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
      appBar: AppBar(title: Text(widget.title), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: LayoutBuilder(
          builder: (context, constraints) {
            int crossAxisCount = 2;

            // لو الشاشة كبيرة (تابلت)
            if (constraints.maxWidth >= 700) {
              crossAxisCount = 3;
            }

            final spacing = 8.0;

            final cardWidth =
                (constraints.maxWidth - (crossAxisCount - 1) * spacing) /
                crossAxisCount;

            // عايزين الأربع صفوف يملوا الشاشة
            final cardHeight = (constraints.maxHeight - (3 * spacing)) / 4;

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
    );
  }
}
