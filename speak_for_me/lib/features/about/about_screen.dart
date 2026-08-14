import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart';

import '../../app/theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _openGitHub() async {
    final uri = Uri.parse('https://github.com/michaeledwar255-cell');

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("عن التطبيق"), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        child: Column(
          children: [
            // Logo
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Icon(
                Icons.record_voice_over_rounded,
                size: 50,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 20),

            // App name
            const Text(
              "SpeakForMe",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 8),

            // Arabic slogan
            const Text(
              "لأن لكل إنسان صوتًا يستحق أن يُسمع",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 30),

            // About
            _InfoCard(
              icon: Icons.info_outline_rounded,
              title: "SpeakForMe عن",
              text:
                  "هو تطبيق تواصل مجاني يساعد الأشخاص SpeakForMe "
                  "الذين لا يستطيعون التحدث على التعبير عن احتياجاتهم "
                  "ومشاعرهم بسهولة من خلال عبارات واضحة وسهلة الاستخدام",
            ),

            const SizedBox(height: 14),

            // Goal
            _InfoCard(
              icon: Icons.favorite_outline_rounded,
              title: "هدف التطبيق",
              text:
                  "هدفنا توفير وسيلة بسيطة وإنسانية للتواصل، تساعد "
                  "المستخدم على إيصال ما يحتاج إليه بسرعة ووضوح",
            ),

            const SizedBox(height: 36),

            // Developer
            const Text(
              "Developed by Michael Edwar",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 8),

            // Email
            GestureDetector(
              onLongPress: () {
                Clipboard.setData(
                  const ClipboardData(text: "michaeledwar255@gmail.com"),
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "تم نسخ البريد الإلكتروني",
                      textAlign: TextAlign.center,
                    ),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: const Text(
                "michaeledwar255@gmail.com",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: AppColors.subtitle),
              ),
            ),
            const SizedBox(height: 12),

            // GitHub
            InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: _openGitHub,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.code_rounded,
                      size: 20,
                      color: AppColors.primary,
                    ),

                    const SizedBox(width: 7),

                    const Text(
                      "GitHub",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(width: 4),

                    const Icon(
                      Icons.open_in_new_rounded,
                      size: 16,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 28),

            // Version
            const Text(
              "Version 1.0.0",
              style: TextStyle(color: AppColors.subtitle, fontSize: 13),
            ),

            const SizedBox(height: 8),

            const Text(
              "Because every voice deserves to be heard.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.subtitle,
                fontSize: 13,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.primary, size: 28),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    text,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: AppColors.subtitle,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
