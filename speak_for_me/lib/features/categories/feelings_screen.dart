import 'package:flutter/material.dart';

import '../../core/data/communication_items.dart';
import 'category_screen.dart';

class FeelingsScreen extends StatelessWidget {
  const FeelingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CategoryScreen(title: "المشاعر", items: feelings);
  }
}
