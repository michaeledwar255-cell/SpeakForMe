import 'package:flutter/material.dart';
import '../models/communication_item.dart';

/// ===============================
/// الاحتياجات الأساسية
/// ===============================

final List<CommunicationItem> basicNeeds = [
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
  CommunicationItem(
    title: "حمام",
    phrase: "أريد الذهاب إلى الحَمَّام.",
    icon: Icons.wc,
  ),
  CommunicationItem(title: "نوم", phrase: "أريد النوم.", icon: Icons.bed),
  CommunicationItem(
    title: "دواء",
    phrase: "أريد الدَّواء.",
    icon: Icons.medication,
  ),
  CommunicationItem(title: "ألم", phrase: "أشعر بألم.", icon: Icons.healing),
  CommunicationItem(
    title: "ساعدني",
    phrase: "أحتاج إلى المساعدة.",
    icon: Icons.volunteer_activism,
  ),
  CommunicationItem(
    title: "غيّر وضعي",
    phrase: "من فضلك غيّر وَضْعي.",
    icon: Icons.accessibility_new,
  ),
];

/// ===============================
/// الاحتياجات الإضافية
/// ===============================

final List<CommunicationItem> additionalNeeds = [
  CommunicationItem(title: "برد", phrase: "أشعر بالبرد.", icon: Icons.ac_unit),
  CommunicationItem(title: "حر", phrase: "أشعر بالحر.", icon: Icons.wb_sunny),
  CommunicationItem(title: "راحة", phrase: "أريد الراحة.", icon: Icons.weekend),
  CommunicationItem(
    title: "تلفاز",
    phrase: "أريد مشاهدة التلفاز.",
    icon: Icons.tv,
  ),
  CommunicationItem(
    title: "قراءة",
    phrase: "أريد القراءة.",
    icon: Icons.menu_book,
  ),
  CommunicationItem(
    title: "اتصال",
    phrase: "أريد الاتصال بأحد.",
    icon: Icons.call,
  ),
  CommunicationItem(
    title: "صلاة",
    phrase: "أريد الصلاة.",
    icon: Icons.auto_awesome,
  ),
  CommunicationItem(title: "شكراً", phrase: "شكراً لك.", icon: Icons.favorite),
];

/// ===============================
/// المشاعر
/// ===============================

final List<CommunicationItem> feelings = [
  CommunicationItem(
    title: "سعيد",
    phrase: "أنا سعيد.",
    icon: Icons.sentiment_satisfied,
  ),
  CommunicationItem(
    title: "حزين",
    phrase: "أنا حزين.",
    icon: Icons.sentiment_dissatisfied,
  ),
  CommunicationItem(title: "غاضب", phrase: "أنا غاضب.", icon: Icons.mood_bad),
  CommunicationItem(
    title: "خائف",
    phrase: "أنا خائف.",
    icon: Icons.warning_amber,
  ),
  CommunicationItem(
    title: "متعب",
    phrase: "أنا متعب.",
    icon: Icons.airline_seat_flat,
  ),
  CommunicationItem(title: "محبط", phrase: "أنا محبط.", icon: Icons.cloud),
  CommunicationItem(title: "بخير", phrase: "أنا بخير.", icon: Icons.thumb_up),
  CommunicationItem(
    title: "أبكي",
    phrase: "أشعر بالرغبة في البكاء.",
    icon: Icons.sentiment_very_dissatisfied,
  ),
];

/// ===============================
/// الطوارئ
/// ===============================

final List<CommunicationItem> emergency = [
  CommunicationItem(
    title: "طبيب",
    phrase: "اتصل بالطبيب من فضلك.",
    icon: Icons.local_hospital,
  ),
  CommunicationItem(
    title: "طارئ",
    phrase: "هذه حالة طارئة.",
    icon: Icons.emergency,
  ),
  CommunicationItem(
    title: "ألم شديد",
    phrase: "أشعر بألم شديد.",
    icon: Icons.priority_high,
  ),
  CommunicationItem(
    title: "حالاً",
    phrase: "ساعدني حالاً من فضلك.",
    icon: Icons.sos,
  ),
];
