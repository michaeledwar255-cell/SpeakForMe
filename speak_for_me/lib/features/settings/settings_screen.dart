import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../services/app_settings_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final settings = AppSettingsService.instance;

  @override
  void initState() {
    super.initState();
    settings.load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الإعدادات"), centerTitle: true),
      body: AnimatedBuilder(
        animation: settings,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const SizedBox(height: 8),

              Text(
                "إعدادات التطبيق",
                style: Theme.of(context).textTheme.titleLarge,
              ),

              const SizedBox(height: 16),

              _SettingCard(
                icon: Icons.volume_up_rounded,
                title: "الصوت",
                subtitle: "تشغيل نطق العبارات عند الضغط عليها",
                value: settings.soundEnabled,
                onChanged: settings.setSoundEnabled,
              ),

              const SizedBox(height: 12),

              _SettingCard(
                icon: Icons.vibration_rounded,
                title: "الاهتزاز",
                subtitle: "اهتزاز خفيف عند الضغط على الأزرار",
                value: settings.vibrationEnabled,
                onChanged: settings.setVibrationEnabled,
              ),

              const SizedBox(height: 28),

              Center(
                child: Text(
                  "SpeakForMe",
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SettingCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppColors.primary, size: 26),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.subtitle,
                    ),
                  ),
                ],
              ),
            ),

            Switch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}
