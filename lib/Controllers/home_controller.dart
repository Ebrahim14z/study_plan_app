import 'package:get/get.dart';

class HomeController extends GetxController {
  var userName = "Ahmed".obs;
  var subjectsCount = 3.obs;

  var nearestExamDays = 8.obs;
  var nearestExamSubject = "Mathematics".obs;

  var todayHours = 3.0.obs;
  var completedToday = 1.5.obs;

  var subjects = [
    {
      "name": "Mathematics",
      "days": 8,
      "hoursPerDay": 3,
      "progress": 0.65,
      "color": 0xFF1D9E75,
    },
    {
      "name": "Physics",
      "days": 14,
      "hoursPerDay": 2,
      "progress": 0.30,
      "color": 0xFF7F77DD,
    },
    {
      "name": "Chemistry",
      "days": 20,
      "hoursPerDay": 2,
      "progress": 0.10,
      "color": 0xFFD85A30,
    },
  ].obs;
}
