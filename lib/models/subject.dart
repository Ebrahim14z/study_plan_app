// lib/models/subject.dart
import 'package:get/get.dart';
import 'package:study_palnner_app/config/difficulty_config.dart';

class Subject {
  final String name;
  final DateTime examDate;
  final int hoursPerDay; // الساعات اللي المستخدم اختارها
  final int color;
  final Difficulty difficulty;
  RxDouble progress;

  Subject({
    required this.name,
    required this.examDate,
    required this.hoursPerDay,
    required this.color,
    this.difficulty = Difficulty.medium,
    double initialProgress = 0.0,
  }) : progress = initialProgress.obs;

  // 1️⃣ الأيام المتبقية
  int get daysLeft {
    final today = DateTime.now();
    return examDate
        .difference(DateTime(today.year, today.month, today.day))
        .inDays;
  }

  // 2️⃣ إجمالي الساعات بعد تطبيق معامل الصعوبة
  double get totalHours {
    final multiplier = DifficultyConfig.getMultiplier(difficulty);
    return (daysLeft * hoursPerDay * multiplier);
  }

  // 3️⃣ الساعات الفعلية كل يوم بعد الصعوبة
  double get effectiveHoursPerDay {
    if (daysLeft == 0) return 0;
    return totalHours / daysLeft;
  }

  String get difficultyLabel => DifficultyConfig.getLabel(difficulty);
}
