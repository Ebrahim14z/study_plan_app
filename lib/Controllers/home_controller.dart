// // import 'package:get/get.dart';

// // class Subject {
// //   final String name;
// //   final DateTime examDate;
// //   final int hoursPerDay;
// //   final int color;
// //   RxDouble progress;

// //   Subject({
// //     required this.name,
// //     required this.examDate,
// //     required this.hoursPerDay,
// //     required this.color,
// //     double initialProgress = 0.0,
// //   }) : progress = initialProgress.obs;

// //   int get daysLeft {
// //     final today = DateTime.now();
// //     return examDate
// //         .difference(DateTime(today.year, today.month, today.day))
// //         .inDays;
// //   }

// //   int get totalHours => daysLeft * hoursPerDay;
// // }

// // class HomeController extends GetxController {
// //   var userName = "Ahmed".obs;

// //   var subjects = <Subject>[].obs;

// //   // Today's study
// //   var todayHours = 0.0.obs;
// //   var completedToday = 0.0.obs;

// //   @override
// //   void onInit() {
// //     super.onInit();
// //     _loadSubjects();
// //     _calcTodayHours();
// //   }

// //   void _loadSubjects() {
// //     subjects.assignAll([
// //       Subject(
// //         name: "Mathematics",
// //         examDate: DateTime.now().add(const Duration(days: 8)),
// //         hoursPerDay: 3,
// //         color: 0xFF1D9E75,
// //         initialProgress: 0.65,
// //       ),
// //       Subject(
// //         name: "Physics",
// //         examDate: DateTime.now().add(const Duration(days: 14)),
// //         hoursPerDay: 2,
// //         color: 0xFF7F77DD,
// //         initialProgress: 0.30,
// //       ),
// //       Subject(
// //         name: "Chemistry",
// //         examDate: DateTime.now().add(const Duration(days: 20)),
// //         hoursPerDay: 2,
// //         color: 0xFFD85A30,
// //         initialProgress: 0.10,
// //       ),
// //     ]);
// //   }

// //   void _calcTodayHours() {
// //     double total = 0;
// //     for (var s in subjects) {
// //       total += s.hoursPerDay;
// //     }
// //     todayHours.value = total;
// //     completedToday.value = (total * 0.5).roundToDouble(); // example
// //   }

// //   // nearest exam — computed from real dates
// //   Subject? get nearestSubject {
// //     if (subjects.isEmpty) return null;
// //     return subjects.reduce((a, b) => a.daysLeft < b.daysLeft ? a : b);
// //   }

// //   int get subjectsCount => subjects.length;

// //   void addSubject(Subject s) {
// //     subjects.add(s);
// //     _calcTodayHours();
// //   }

// //   void updateProgress(Subject subject, double value) {
// //     subject.progress.value = value.clamp(0.0, 1.0);
// //   }
// // }

// import 'package:get/get.dart';

// class Subject {
//   final String name;
//   final DateTime examDate;
//   final int hoursPerDay;
//   final int color;
//   RxDouble progress;

//   Subject({
//     required this.name,
//     required this.examDate,
//     required this.hoursPerDay,
//     required this.color,
//     double initialProgress = 0.0,
//   }) : progress = initialProgress.obs;

//   int get daysLeft {
//     final today = DateTime.now();
//     return examDate
//         .difference(DateTime(today.year, today.month, today.day))
//         .inDays;
//   }

//   int get totalHours => daysLeft * hoursPerDay;
// }

// class HomeController extends GetxController {
//   var userName = "Ahmed".obs;
//   var subjects = <Subject>[].obs;
//   var todayHours = 0.0.obs;
//   var completedToday = 0.0.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     _loadSubjects();
//     _calcTodayHours();
//   }

//   void _loadSubjects() {
//     subjects.assignAll([
//       Subject(
//         name: "Mathematics",
//         examDate: DateTime.now().add(const Duration(days: 8)),
//         hoursPerDay: 3,
//         color: 0xFF1D9E75,
//         initialProgress: 0.65,
//       ),
//       Subject(
//         name: "Physics",
//         examDate: DateTime.now().add(const Duration(days: 14)),
//         hoursPerDay: 2,
//         color: 0xFF7F77DD,
//         initialProgress: 0.30,
//       ),
//       Subject(
//         name: "Chemistry",
//         examDate: DateTime.now().add(const Duration(days: 20)),
//         hoursPerDay: 2,
//         color: 0xFFD85A30,
//         initialProgress: 0.10,
//       ),
//     ]);
//   }

//   void _calcTodayHours() {
//     double total = subjects.fold(0, (sum, s) => sum + s.hoursPerDay);
//     todayHours.value = total;
//     completedToday.value = (total * 0.5).roundToDouble();
//   }

//   Subject? get nearestSubject {
//     if (subjects.isEmpty) return null;
//     return subjects.reduce((a, b) => a.daysLeft < b.daysLeft ? a : b);
//   }

//   int get subjectsCount => subjects.length;

//   void addSubject(Subject s) {
//     subjects.add(s);
//     _calcTodayHours();
//   }

//   void updateProgress(Subject subject, double value) {
//     subject.progress.value = value.clamp(0.0, 1.0);
//   }
// }

// lib/controllers/home_controller.dart
// import 'package:get/get.dart';
// import 'package:study_palnner_app/config/difficulty_config.dart';
// import 'package:study_palnner_app/models/subject.dart';
// import 'package:study_palnner_app/services/plan_generator.dart';

// class HomeController extends GetxController {
//   var userName = "Ahmed".obs;
//   var subjects = <Subject>[].obs;

//   // كل مادة معاها الـ plan بتاعها
//   final Map<String, List<DayPlan>> _plans = {};

//   var todayHours = 0.0.obs;
//   var completedToday = 0.0.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     _loadSubjects();
//     _calcTodayHours();
//   }

//   void _loadSubjects() {
//     final math = Subject(
//       name: "Mathematics",
//       examDate: DateTime.now().add(const Duration(days: 8)),
//       hoursPerDay: 3,
//       color: 0xFF1D9E75,
//       difficulty: Difficulty.hard,
//       initialProgress: 0.65,
//     );
//     final physics = Subject(
//       name: "Physics",
//       examDate: DateTime.now().add(const Duration(days: 14)),
//       hoursPerDay: 2,
//       color: 0xFF7F77DD,
//       difficulty: Difficulty.medium,
//       initialProgress: 0.30,
//     );
//     final chemistry = Subject(
//       name: "Chemistry",
//       examDate: DateTime.now().add(const Duration(days: 20)),
//       hoursPerDay: 2,
//       color: 0xFFD85A30,
//       difficulty: Difficulty.easy,
//       initialProgress: 0.10,
//     );

//     addSubject(math, PlanGenerator.generate(math));
//     addSubject(physics, PlanGenerator.generate(physics));
//     addSubject(chemistry, PlanGenerator.generate(chemistry));
//   }

//   void _calcTodayHours() {
//     todayHours.value = subjects.fold(0, (s, e) => s + e.effectiveHoursPerDay);
//     completedToday.value = (todayHours.value * 0.5).roundToDouble();
//   }

//   void addSubject(Subject s, List<DayPlan> plan) {
//     subjects.add(s);
//     _plans[s.name] = plan; // حفظ الـ plan
//     _calcTodayHours();
//   }

//   // 5️⃣ جلب الـ plan لأي مادة
//   List<DayPlan> getPlan(Subject s) => _plans[s.name] ?? [];

//   Subject? get nearestSubject {
//     if (subjects.isEmpty) return null;
//     return subjects.reduce((a, b) => a.daysLeft < b.daysLeft ? a : b);
//   }

//   int get subjectsCount => subjects.length;
// }

// lib/controllers/home_controller.dart
// import 'package:get/get.dart';
// import 'package:study_palnner_app/models/subject.dart';
// import 'package:study_palnner_app/services/plan_generator.dart';
// import 'package:study_palnner_app/services/storage_service.dart';

// class HomeController extends GetxController {
//   var userName = "Ahmed".obs;
//   var subjects = <Subject>[].obs;
//   var todayHours = 0.0.obs;
//   var completedToday = 0.0.obs;

//   // كل مادة معاها الـ plan بتاعها — key هو الـ name + examDate
//   final Map<String, List<DayPlan>> _plans = {};

//   @override
//   void onInit() {
//     super.onInit();
//     _loadFromStorage();
//   }

//   void _loadFromStorage() {
//     final saved = StorageService.loadSubjects();

//     if (saved.isEmpty) {
//       // أول مرة — مفيش بيانات محفوظة، ابدأ فاضي
//       _calcTodayHours();
//       return;
//     }

//     // فيه بيانات محفوظة — حمّلها وولّد الـ plans
//     for (final subject in saved) {
//       final plan = PlanGenerator.generate(subject);
//       subjects.add(subject);
//       _plans[_planKey(subject)] = plan;
//     }

//     _calcTodayHours();
//   }

//   // key فريد لكل مادة — اسم + تاريخ
//   String _planKey(Subject s) => "${s.name}_${s.examDate.toIso8601String()}";

//   void _calcTodayHours() {
//     todayHours.value = subjects.fold(
//       0,
//       (sum, s) => sum + s.effectiveHoursPerDay,
//     );
//     completedToday.value = (todayHours.value * 0.5).roundToDouble();
//   }

//   void addSubject(Subject s, List<DayPlan> plan) {
//     subjects.add(s);
//     _plans[_planKey(s)] = plan;
//     _calcTodayHours();
//     StorageService.saveSubjects(subjects); // ← حفظ فوري
//   }

//   // جلب الـ plan لأي مادة
//   List<DayPlan> getPlan(Subject s) {
//     final key = _planKey(s);

//     // لو الـ plan مش موجودة — ولّدها تلقائياً
//     if (!_plans.containsKey(key)) {
//       _plans[key] = PlanGenerator.generate(s);
//     }

//     return _plans[key]!;
//   }

//   void updateProgress(Subject s) {
//     StorageService.saveSubjects(subjects); // حفظ بعد كل تحديث
//   }

//   void removeSubject(Subject s) {
//     subjects.remove(s);
//     _plans.remove(_planKey(s));
//     _calcTodayHours();
//     StorageService.saveSubjects(subjects);
//   }

//   void clearAll() {
//     subjects.clear();
//     _plans.clear();
//     _calcTodayHours();
//     StorageService.clear();
//   }

//   Subject? get nearestSubject {
//     if (subjects.isEmpty) return null;
//     return subjects.reduce((a, b) => a.daysLeft < b.daysLeft ? a : b);
//   }

//   int get subjectsCount => subjects.length;
// }

import 'package:get/get.dart';
import 'package:study_palnner_app/models/subject.dart';
import 'package:study_palnner_app/services/plan_generator.dart';
import 'package:study_palnner_app/services/storage_service.dart';

class HomeController extends GetxController {
  var userName = "Ahmed".obs;
  var subjects = <Subject>[].obs;
  var todayHours = 0.0.obs;
  var completedToday = 0.0.obs;

  final Map<String, List<DayPlan>> _plans = {};

  @override
  void onInit() {
    super.onInit();
    _loadFromStorage();
  }

  void _loadFromStorage() {
    final saved = StorageService.loadSubjects();

    if (saved.isEmpty) {
      _calcTodayHours();
      return;
    }

    for (final subject in saved) {
      final plan = PlanGenerator.generate(subject);
      subjects.add(subject);
      _plans[_planKey(subject)] = plan;
    }

    _calcTodayHours();
  }

  String _planKey(Subject s) => "${s.name}_${s.examDate.toIso8601String()}";

  void _calcTodayHours() {
    todayHours.value = subjects.fold(
      0,
      (sum, s) => sum + s.effectiveHoursPerDay,
    );
    completedToday.value = (todayHours.value * 0.5).roundToDouble();
  }

  void addSubject(Subject s, List<DayPlan> plan) {
    subjects.add(s);
    _plans[_planKey(s)] = plan;
    _calcTodayHours();
    StorageService.saveSubjects(subjects);
  }

  List<DayPlan> getPlan(Subject s) {
    final key = _planKey(s);
    if (!_plans.containsKey(key)) {
      _plans[key] = PlanGenerator.generate(s);
    }
    return _plans[key]!;
  }

  void updateProgress(Subject s) {
    StorageService.saveSubjects(subjects);
  }

  void removeSubject(Subject s) {
    subjects.remove(s);
    _plans.remove(_planKey(s));
    _calcTodayHours();
    StorageService.saveSubjects(subjects);
  }

  void clearAll() {
    subjects.clear();
    _plans.clear();
    _calcTodayHours();
    StorageService.clear();
  }

  Subject? get nearestSubject {
    if (subjects.isEmpty) return null;
    return subjects.reduce((a, b) => a.daysLeft < b.daysLeft ? a : b);
  }

  int get subjectsCount => subjects.length;
}
