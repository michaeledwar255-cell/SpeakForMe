import 'package:flutter/material.dart';

import '../models/communication_item.dart';

const List<CommunicationItem> communicationItems = [
  CommunicationItem(
    title: "الحمام",
    phrase: "أريد الذهاب إلى الحمام.",
    icon: Icons.wc,
  ),

  CommunicationItem(
    title: "ماء",
    phrase: "أريد شرب الماء.",
    icon: Icons.water_drop,
  ),

  CommunicationItem(
    title: "طعام",
    phrase: "أريد تناول الطعام.",
    icon: Icons.restaurant,
  ),

  CommunicationItem(title: "نوم", phrase: "أريد النوم.", icon: Icons.bed),

  CommunicationItem(title: "ألم", phrase: "أشعر بألم.", icon: Icons.healing),

  CommunicationItem(
    title: "طبيب",
    phrase: "أريد الطبيب.",
    icon: Icons.local_hospital,
  ),

  CommunicationItem(
    title: "مساعدة",
    phrase: "أحتاج إلى المساعدة.",
    icon: Icons.support_agent,
  ),

  CommunicationItem(
    title: "بخير",
    phrase: "أنا بخير.",
    icon: Icons.sentiment_satisfied_alt,
  ),
];
