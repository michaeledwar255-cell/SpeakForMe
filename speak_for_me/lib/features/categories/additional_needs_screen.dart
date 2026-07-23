import 'package:flutter/material.dart';

import '../../core/data/communication_items.dart';
import 'category_screen.dart';

class AdditionalNeedsScreen extends StatelessWidget {
  const AdditionalNeedsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CategoryScreen(title: "الاحتياجات الإضافية", items: additionalNeeds);
  }
}
