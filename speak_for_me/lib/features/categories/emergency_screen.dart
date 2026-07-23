import 'package:flutter/material.dart';

import '../../core/data/communication_items.dart';
import 'category_screen.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CategoryScreen(title: "الطوارئ", items: emergency);
  }
}
