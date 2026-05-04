import 'package:get/get.dart';

class ProgressController extends GetxController {
  var weeklyHours = 14.5.obs;
  var streakDays = 5.obs;

  var subjectsProgress = [
    {"name": "Mathematics", "progress": 0.65, "color": 0xFF1D9E75},
    {"name": "Physics", "progress": 0.30, "color": 0xFF7F77DD},
    {"name": "Chemistry", "progress": 0.10, "color": 0xFFD85A30},
  ].obs;

  var weeklyBars = [0.7, 1.0, 0.6, 0.85, 0.9, 0.3, 0.2].obs;
}
