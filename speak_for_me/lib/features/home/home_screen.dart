import 'package:flutter/material.dart';

import '../../shared/widgets/category_card.dart';

import '../categories/basic_needs_screen.dart';
import '../categories/feelings_screen.dart';
import '../categories/emergency_screen.dart';
import '../categories/additional_needs_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SpeakForMe"), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 10),

              const Text(
                "اختر ما تريد التعبير عنه",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.95,
                  children: [
                    CategoryCard(
                      title: "الاحتياجات الأساسية",
                      icon: Icons.favorite,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const BasicNeedsScreen(),
                          ),
                        );
                      },
                    ),

                    CategoryCard(
                      title: "المشاعر",
                      icon: Icons.emoji_emotions,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FeelingsScreen(),
                          ),
                        );
                      },
                    ),

                    CategoryCard(
                      title: "الطوارئ",
                      icon: Icons.emergency,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const EmergencyScreen(),
                          ),
                        );
                      },
                    ),

                    CategoryCard(
                      title: "احتياجات إضافية",
                      icon: Icons.apps,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AdditionalNeedsScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
