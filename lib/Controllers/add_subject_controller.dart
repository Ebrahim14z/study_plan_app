// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:study_palnner_app/Controllers/home_controller.dart';

// class AddSubjectController extends GetxController {
//   final nameController = TextEditingController();

//   var selectedDate = Rxn<DateTime>();
//   var hoursPerDay = 2.0.obs;
//   var difficulty = "Medium".obs;

//   // Color options per subject — cycles automatically
//   final List<int> subjectColors = [
//     0xFF1D9E75,
//     0xFF7F77DD,
//     0xFFD85A30,
//     0xFF378ADD,
//     0xFFBA7517,
//     0xFFD4537E,
//   ];

//   String get formattedDate {
//     if (selectedDate.value == null) return "Select Exam Date";
//     final d = selectedDate.value!;
//     const months = [
//       '',
//       'Jan',
//       'Feb',
//       'Mar',
//       'Apr',
//       'May',
//       'Jun',
//       'Jul',
//       'Aug',
//       'Sep',
//       'Oct',
//       'Nov',
//       'Dec',
//     ];
//     return "${d.day} ${months[d.month]} ${d.year}";
//   }

//   int get daysUntilExam {
//     if (selectedDate.value == null) return 0;
//     final today = DateTime.now();
//     return selectedDate.value!
//         .difference(DateTime(today.year, today.month, today.day))
//         .inDays;
//   }

//   void pickDate(BuildContext context) async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now().add(const Duration(days: 7)),
//       firstDate: DateTime.now().add(const Duration(days: 1)),
//       lastDate: DateTime(2030),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: Color(0xFF1D9E75),
//               onSurface: Color(0xFF111111),
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );
//     if (picked != null) selectedDate.value = picked;
//   }

//   void calculatePlan() {
//     if (nameController.text.trim().isEmpty) {
//       Get.snackbar(
//         "Missing Subject Name",
//         "Please enter the subject name",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: const Color(0xFFFFEDED),
//         colorText: const Color(0xFF993C1D),
//         margin: const EdgeInsets.all(16),
//         borderRadius: 12,
//       );
//       return;
//     }
//     if (selectedDate.value == null) {
//       Get.snackbar(
//         "Missing Exam Date",
//         "Please select the exam date",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: const Color(0xFFFFEDED),
//         colorText: const Color(0xFF993C1D),
//         margin: const EdgeInsets.all(16),
//         borderRadius: 12,
//       );
//       return;
//     }

//     final homeController = Get.find<HomeController>();

//     // Pick color based on current count
//     final colorIndex = homeController.subjects.length % subjectColors.length;

//     final newSubject = Subject(
//       name: nameController.text.trim(),
//       examDate: selectedDate.value!,
//       hoursPerDay: hoursPerDay.value.toInt(),
//       color: subjectColors[colorIndex],
//       initialProgress: 0.0,
//     );

//     homeController.addSubject(newSubject);

//     Get.back();

//     Get.snackbar(
//       "Subject Added!",
//       "${nameController.text.trim()} plan is ready",
//       snackPosition: SnackPosition.BOTTOM,
//       backgroundColor: const Color(0xFFE1F5EE),
//       colorText: const Color(0xFF0F6E56),
//       margin: const EdgeInsets.all(16),
//       borderRadius: 12,
//     );
//   }

//   @override
//   void onClose() {
//     nameController.dispose();
//     super.onClose();
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:study_palnner_app/Controllers/home_controller.dart';

// class AddSubjectController extends GetxController {
//   final nameController = TextEditingController();
//   var selectedDate = Rxn<DateTime>();
//   var hoursPerDay = 2.0.obs;
//   var difficulty = "Medium".obs;

//   final List<int> subjectColors = [
//     0xFF1D9E75,
//     0xFF7F77DD,
//     0xFFD85A30,
//     0xFF378ADD,
//     0xFFBA7517,
//     0xFFD4537E,
//   ];

//   String get formattedDate {
//     if (selectedDate.value == null) return "Select Exam Date";
//     final d = selectedDate.value!;
//     const months = [
//       '',
//       'Jan',
//       'Feb',
//       'Mar',
//       'Apr',
//       'May',
//       'Jun',
//       'Jul',
//       'Aug',
//       'Sep',
//       'Oct',
//       'Nov',
//       'Dec',
//     ];
//     return "${d.day} ${months[d.month]} ${d.year}";
//   }

//   int get daysUntilExam {
//     if (selectedDate.value == null) return 0;
//     final today = DateTime.now();
//     return selectedDate.value!
//         .difference(DateTime(today.year, today.month, today.day))
//         .inDays;
//   }

//   void pickDate(BuildContext context) async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now().add(const Duration(days: 7)),
//       firstDate: DateTime.now().add(const Duration(days: 1)),
//       lastDate: DateTime(2030),
//       builder: (context, child) => Theme(
//         data: Theme.of(context).copyWith(
//           colorScheme: const ColorScheme.light(
//             primary: Color(0xFF1D9E75),
//             onSurface: Color(0xFF111111),
//           ),
//         ),
//         child: child!,
//       ),
//     );
//     if (picked != null) selectedDate.value = picked;
//   }

//   void calculatePlan() {
//     if (nameController.text.trim().isEmpty) {
//       Get.snackbar(
//         "Missing Name",
//         "Please enter the subject name",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: const Color(0xFFFAECE7),
//         colorText: const Color(0xFF993C1D),
//         margin: const EdgeInsets.all(16),
//         borderRadius: 12,
//       );
//       return;
//     }
//     if (selectedDate.value == null) {
//       Get.snackbar(
//         "Missing Date",
//         "Please select the exam date",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: const Color(0xFFFAECE7),
//         colorText: const Color(0xFF993C1D),
//         margin: const EdgeInsets.all(16),
//         borderRadius: 12,
//       );
//       return;
//     }

//     final homeController = Get.find<HomeController>();
//     final colorIndex = homeController.subjects.length % subjectColors.length;

//     homeController.addSubject(
//       Subject(
//         name: nameController.text.trim(),
//         examDate: selectedDate.value!,
//         hoursPerDay: hoursPerDay.value.toInt(),
//         color: subjectColors[colorIndex],
//       ),
//     );

//     Get.back();
//     Get.snackbar(
//       "Subject Added!",
//       "${nameController.text.trim()} plan is ready",
//       snackPosition: SnackPosition.BOTTOM,
//       backgroundColor: const Color(0xFFE1F5EE),
//       colorText: const Color(0xFF0F6E56),
//       margin: const EdgeInsets.all(16),
//       borderRadius: 12,
//     );
//   }

//   @override
//   void onClose() {
//     nameController.dispose();
//     super.onClose();
//   }
// }

// lib/controllers/add_subject_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_palnner_app/Controllers/home_controller.dart';
import 'package:study_palnner_app/config/difficulty_config.dart';
import 'package:study_palnner_app/models/subject.dart';
import 'package:study_palnner_app/services/plan_generator.dart';

class AddSubjectController extends GetxController {
  final nameController = TextEditingController();
  var selectedDate = Rxn<DateTime>();
  var hoursPerDay = 2.0.obs;
  var difficulty = Difficulty.medium.obs;

  // Summary يتحدث تلقائياً
  var planSummary = Rxn<Map<String, dynamic>>();

  final List<int> subjectColors = [
    0xFF1D9E75,
    0xFF7F77DD,
    0xFFD85A30,
    0xFF378ADD,
    0xFFBA7517,
    0xFFD4537E,
  ];

  String get formattedDate {
    if (selectedDate.value == null) return "Select Exam Date";
    final d = selectedDate.value!;
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return "${d.day} ${months[d.month]} ${d.year}";
  }

  int get daysUntilExam {
    if (selectedDate.value == null) return 0;
    final today = DateTime.now();
    return selectedDate.value!
        .difference(DateTime(today.year, today.month, today.day))
        .inDays;
  }

  void updateSummary() => _updateSummary();
  // كل ما يتغير أي حاجة نحدث الـ summary
  void _updateSummary() {
    if (selectedDate.value == null) return;
    final tempSubject = Subject(
      name: nameController.text,
      examDate: selectedDate.value!,
      hoursPerDay: hoursPerDay.value.toInt(),
      color: 0xFF1D9E75,
      difficulty: difficulty.value,
    );
    planSummary.value = PlanGenerator.getSummary(tempSubject);
  }

  void pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now().add(const Duration(days: 1)),
      lastDate: DateTime(2030),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Color(0xFF1D9E75),
            onSurface: Color(0xFF111111),
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      selectedDate.value = picked;
      _updateSummary();
    }
  }

  void setHours(double v) {
    hoursPerDay.value = v;
    _updateSummary();
  }

  void setDifficulty(Difficulty d) {
    difficulty.value = d;
    _updateSummary();
  }

  void calculatePlan() {
    if (nameController.text.trim().isEmpty) {
      _showError("Missing Name", "Please enter the subject name");
      return;
    }
    if (selectedDate.value == null) {
      _showError("Missing Date", "Please select the exam date");
      return;
    }

    final homeController = Get.find<HomeController>();
    final colorIndex = homeController.subjects.length % subjectColors.length;

    final newSubject = Subject(
      name: nameController.text.trim(),
      examDate: selectedDate.value!,
      hoursPerDay: hoursPerDay.value.toInt(),
      color: subjectColors[colorIndex],
      difficulty: difficulty.value,
    );

    // 4️⃣ نولد الـ plan ونحفظه مع الـ subject
    final plan = PlanGenerator.generate(newSubject);
    homeController.addSubject(newSubject, plan);

    Get.back();
    Get.snackbar(
      "Plan Created!",
      "${newSubject.name} — ${plan.length} day plan ready",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFFE1F5EE),
      colorText: const Color(0xFF0F6E56),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void _showError(String title, String msg) {
    Get.snackbar(
      title,
      msg,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFFFAECE7),
      colorText: const Color(0xFF993C1D),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}
