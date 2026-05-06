// lib/services/plan_generator.dart
import 'package:study_palnner_app/Controllers/home_controller.dart';
import 'package:study_palnner_app/config/difficulty_config.dart';
import 'package:study_palnner_app/models/subject.dart';

class DayPlan {
  final int dayNumber;
  final DateTime date;
  final String phase;
  final double hours;
  final List<String> tasks;

  DayPlan({
    required this.dayNumber,
    required this.date,
    required this.phase,
    required this.hours,
    required this.tasks,
  });
}

class PlanGenerator {
  static List<DayPlan> generate(Subject subject) {
    final days = subject.daysLeft;
    if (days <= 0) return [];

    final List<DayPlan> plan = [];

    for (int i = 0; i < days; i++) {
      // 3️⃣ تحديد المرحلة بناءً على نسبة التقدم
      final phase = _getPhase(i, days);

      // 4️⃣ جلب الـ tasks حسب المرحلة والصعوبة
      final tasks = DifficultyConfig.getTasksForPhase(
        phase,
        subject.difficulty,
      );

      plan.add(
        DayPlan(
          dayNumber: i + 1,
          date: DateTime.now().add(Duration(days: i)),
          phase: phase,
          hours: subject.effectiveHoursPerDay,
          tasks: tasks,
        ),
      );
    }

    return plan;
  }

  static String _getPhase(int dayIndex, int totalDays) {
    final ratio = dayIndex / totalDays;
    if (ratio < 0.4) return "Review Basics";
    if (ratio < 0.75) return "Deep Study";
    return "Final Review";
  }

  // Summary للعرض في الـ Add Subject screen
  static Map<String, dynamic> getSummary(Subject subject) {
    return {
      "daysLeft": subject.daysLeft,
      "totalHours": subject.totalHours.toStringAsFixed(1),
      "hoursPerDay": subject.effectiveHoursPerDay.toStringAsFixed(1),
      "difficulty": subject.difficultyLabel,
      "phases": {
        "Review Basics": (subject.daysLeft * 0.4).ceil(),
        "Deep Study": (subject.daysLeft * 0.35).ceil(),
        "Final Review": (subject.daysLeft * 0.25).ceil(),
      },
    };
  }
}
