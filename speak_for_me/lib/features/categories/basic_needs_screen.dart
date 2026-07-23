import 'package:flutter/material.dart';

import '../../core/data/communication_items.dart';
import 'category_screen.dart';

class BasicNeedsScreen extends StatelessWidget {
  const BasicNeedsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CategoryScreen(title: "الاحتياجات الأساسية", items: basicNeeds);
  }
}
