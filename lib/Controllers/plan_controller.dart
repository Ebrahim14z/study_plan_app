// // import 'dart:ui';

// // import 'package:get/get.dart';
// // import 'package:study_palnner_app/Controllers/home_controller.dart';

// // class StudyTask {
// //   final String title;
// //   final String hint;
// //   final String phase;
// //   final int dayNumber;
// //   RxBool done;

// //   StudyTask({
// //     required this.title,
// //     required this.hint,
// //     required this.phase,
// //     required this.dayNumber,
// //     bool isDone = false,
// //   }) : done = isDone.obs;
// // }

// // class PlanController extends GetxController {
// //   late Subject subject;

// //   var tasks = <StudyTask>[].obs;
// //   var selectedDay = 0.obs; // 0 = today

// //   @override
// //   void onInit() {
// //     super.onInit();
// //     subject = Get.arguments as Subject;
// //     _generateTasks();
// //   }

// //   void _generateTasks() {
// //     final days = subject.daysLeft;
// //     final generated = <StudyTask>[];

// //     for (int i = 0; i < days; i++) {
// //       final phase = _getPhase(i, days);
// //       final dayTasks = _tasksForPhase(phase, i + 1);
// //       generated.addAll(dayTasks);
// //     }

// //     tasks.assignAll(generated);
// //   }

// //   String _getPhase(int dayIndex, int totalDays) {
// //     final ratio = dayIndex / totalDays;
// //     if (ratio < 0.4) return "Review Basics";
// //     if (ratio < 0.75) return "Deep Study";
// //     return "Final Review";
// //   }

// //   List<StudyTask> _tasksForPhase(String phase, int dayNumber) {
// //     switch (phase) {
// //       case "Review Basics":
// //         return [
// //           StudyTask(
// //             title: "Day $dayNumber — Review Basics",
// //             hint: "Read summaries and highlight key points",
// //             phase: phase,
// //             dayNumber: dayNumber,
// //           ),
// //         ];
// //       case "Deep Study":
// //         return [
// //           StudyTask(
// //             title: "Day $dayNumber — Deep Study",
// //             hint: "Solve exercises and review mistakes",
// //             phase: phase,
// //             dayNumber: dayNumber,
// //           ),
// //         ];
// //       case "Final Review":
// //         return [
// //           StudyTask(
// //             title: "Day $dayNumber — Final Review",
// //             hint: "Solve past exams and focus on weak points",
// //             phase: phase,
// //             dayNumber: dayNumber,
// //           ),
// //         ];
// //       default:
// //         return [];
// //     }
// //   }

// //   // Tasks for the selected day only
// //   List<StudyTask> get todayTasks {
// //     return tasks.where((t) => t.dayNumber == selectedDay.value + 1).toList();
// //   }

// //   // All tasks up to today (for progress)
// //   double get progress {
// //     if (tasks.isEmpty) return 0;
// //     final doneTasks = tasks.where((t) => t.done.value).length;
// //     return doneTasks / tasks.length;
// //   }

// //   int get completedCount => tasks.where((t) => t.done.value).length;

// //   void toggleTask(StudyTask task) {
// //     task.done.value = !task.done.value;
// //     tasks.refresh();
// //     // sync progress back to subject
// //     subject.progress.value = progress;
// //   }

// //   String get phaseLabel {
// //     if (tasks.isEmpty) return "";
// //     final ratio = selectedDay.value / subject.daysLeft;
// //     if (ratio < 0.4) return "Review Basics";
// //     if (ratio < 0.75) return "Deep Study";
// //     return "Final Review";
// //   }

// //   Color get phaseColor {
// //     switch (phaseLabel) {
// //       case "Review Basics":
// //         return const Color(0xFF1D9E75);
// //       case "Deep Study":
// //         return const Color(0xFF534AB7);
// //       case "Final Review":
// //         return const Color(0xFFBA7517);
// //       default:
// //         return const Color(0xFF1D9E75);
// //     }
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:study_palnner_app/Controllers/home_controller.dart';

// class StudyTask {
//   final String title;
//   final String hint;
//   final String phase;
//   final int dayNumber;
//   RxBool done;

//   StudyTask({
//     required this.title,
//     required this.hint,
//     required this.phase,
//     required this.dayNumber,
//     bool isDone = false,
//   }) : done = isDone.obs;
// }

// class PlanController extends GetxController {
//   late Subject subject;
//   var tasks = <StudyTask>[].obs;
//   var selectedDay = 0.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     final args = Get.arguments;
//     if (args != null && args is Subject) {
//       subject = args;
//       _generateTasks();
//     } else {
//       Get.back();
//     }
//   }

//   void _generateTasks() {
//     final days = subject.daysLeft;
//     final generated = <StudyTask>[];
//     for (int i = 0; i < days; i++) {
//       final phase = _getPhase(i, days);
//       generated.add(_taskForPhase(phase, i + 1));
//     }
//     tasks.assignAll(generated);
//   }

//   String _getPhase(int dayIndex, int totalDays) {
//     final ratio = dayIndex / totalDays;
//     if (ratio < 0.4) return "Review Basics";
//     if (ratio < 0.75) return "Deep Study";
//     return "Final Review";
//   }

//   StudyTask _taskForPhase(String phase, int dayNumber) {
//     switch (phase) {
//       case "Review Basics":
//         return StudyTask(
//           title: "Day $dayNumber — Review Basics",
//           hint: "Read summaries and highlight key points",
//           phase: phase,
//           dayNumber: dayNumber,
//         );
//       case "Deep Study":
//         return StudyTask(
//           title: "Day $dayNumber — Deep Study",
//           hint: "Solve exercises and review mistakes",
//           phase: phase,
//           dayNumber: dayNumber,
//         );
//       default:
//         return StudyTask(
//           title: "Day $dayNumber — Final Review",
//           hint: "Solve past exams, focus on weak points",
//           phase: phase,
//           dayNumber: dayNumber,
//         );
//     }
//   }

//   List<StudyTask> get todayTasks =>
//       tasks.where((t) => t.dayNumber == selectedDay.value + 1).toList();

//   double get progress {
//     if (tasks.isEmpty) return 0;
//     return tasks.where((t) => t.done.value).length / tasks.length;
//   }

//   int get completedCount => tasks.where((t) => t.done.value).length;

//   void toggleTask(StudyTask task) {
//     task.done.value = !task.done.value;
//     tasks.refresh();
//     subject.progress.value = progress;
//   }

//   Color phaseColor(String phase) {
//     switch (phase) {
//       case "Review Basics":
//         return const Color(0xFF1D9E75);
//       case "Deep Study":
//         return const Color(0xFF534AB7);
//       default:
//         return const Color(0xFFBA7517);
//     }
//   }

//   Color phaseBg(String phase) {
//     switch (phase) {
//       case "Review Basics":
//         return const Color(0xFFE1F5EE);
//       case "Deep Study":
//         return const Color(0xFFEEEDFE);
//       default:
//         return const Color(0xFFFAEEDA);
//     }
//   }
// }

// lib/controllers/plan_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_palnner_app/Controllers/home_controller.dart';
import 'package:study_palnner_app/models/subject.dart';
import 'package:study_palnner_app/services/plan_generator.dart';

class StudyTask {
  final String title;
  final String phase;
  final int dayNumber;
  RxBool done;

  StudyTask({
    required this.title,
    required this.phase,
    required this.dayNumber,
    bool isDone = false,
  }) : done = isDone.obs;
}

class PlanController extends GetxController {
  late Subject subject;
  late List<DayPlan> dayPlans;
  var selectedDay = 0.obs;
  var allTasks = <StudyTask>[].obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args == null || args is! Subject) {
      Get.back();
      return;
    }

    subject = args;
    // 5️⃣ جيب الـ plan من الـ HomeController
    dayPlans = Get.find<HomeController>().getPlan(subject);
    _buildTasks();
  }

  void _buildTasks() {
    final tasks = <StudyTask>[];
    for (final day in dayPlans) {
      for (final taskTitle in day.tasks) {
        tasks.add(
          StudyTask(
            title: taskTitle,
            phase: day.phase,
            dayNumber: day.dayNumber,
          ),
        );
      }
    }
    allTasks.assignAll(tasks);
  }

  // Tasks لليوم المختار بس
  List<StudyTask> get todayTasks =>
      allTasks.where((t) => t.dayNumber == selectedDay.value + 1).toList();

  // معلومات اليوم المختار
  DayPlan? get selectedDayPlan =>
      dayPlans.isNotEmpty && selectedDay.value < dayPlans.length
      ? dayPlans[selectedDay.value]
      : null;

  double get progress {
    if (allTasks.isEmpty) return 0;
    return allTasks.where((t) => t.done.value).length / allTasks.length;
  }

  int get completedCount => allTasks.where((t) => t.done.value).length;

  Color phaseColor(String phase) {
    switch (phase) {
      case "Review Basics":
        return const Color(0xFF1D9E75);
      case "Deep Study":
        return const Color(0xFF534AB7);
      default:
        return const Color(0xFFBA7517);
    }
  }

  Color phaseBg(String phase) {
    switch (phase) {
      case "Review Basics":
        return const Color(0xFFE1F5EE);
      case "Deep Study":
        return const Color(0xFFEEEDFE);
      default:
        return const Color(0xFFFAEEDA);
    }
  }

  void toggleTask(StudyTask task) {
    task.done.value = !task.done.value;
    allTasks.refresh();
    subject.progress.value = progress;

    // ← حفظ التقدم فوراً
    Get.find<HomeController>().updateProgress(subject);
  }
}
