import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../shared/navigation/app_page_route.dart';
import '../../shared/widgets/category_card.dart';

import '../about/about_screen.dart';
import '../categories/additional_needs_screen.dart';
import '../categories/basic_needs_screen.dart';
import '../categories/emergency_screen.dart';
import '../categories/feelings_screen.dart';
import '../settings/settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SpeakForMe"),
        centerTitle: true,

        actions: [
          IconButton(
            tooltip: "الإعدادات",
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.push(
                context,
                AppPageRoute(page: const SettingsScreen()),
              );
            },
          ),

          IconButton(
            tooltip: "عن التطبيق",
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: () {
              Navigator.push(context, AppPageRoute(page: const AboutScreen()));
            },
          ),

          const SizedBox(width: 6),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "اختر ما تريد التعبير عنه",
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              const SizedBox(height: 6),

              Text(
                "اضغط على الرسالة المطلوبة ليتم نطقها",
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: AppColors.subtitle),
              ),

              const SizedBox(height: 24),

              Expanded(
                child: GridView.count(
                  physics: const BouncingScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 18,
                  mainAxisSpacing: 18,
                  childAspectRatio: .95,
                  children: [
                    CategoryCard(
                      title: "الاحتياجات\nالأساسية",
                      icon: Icons.favorite_rounded,
                      onTap: () {
                        Navigator.push(
                          context,
                          AppPageRoute(page: const BasicNeedsScreen()),
                        );
                      },
                    ),

                    CategoryCard(
                      title: "المشاعر",
                      icon: Icons.sentiment_satisfied_alt_rounded,
                      onTap: () {
                        Navigator.push(
                          context,
                          AppPageRoute(page: const FeelingsScreen()),
                        );
                      },
                    ),

                    CategoryCard(
                      title: "الطوارئ",
                      icon: Icons.local_hospital_rounded,
                      onTap: () {
                        Navigator.push(
                          context,
                          AppPageRoute(page: const EmergencyScreen()),
                        );
                      },
                    ),

                    CategoryCard(
                      title: "احتياجات\nإضافية",
                      icon: Icons.widgets_rounded,
                      onTap: () {
                        Navigator.push(
                          context,
                          AppPageRoute(page: const AdditionalNeedsScreen()),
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
