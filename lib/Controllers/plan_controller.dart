import 'package:get/get.dart';

class PlanController extends GetxController {
  var subjectName = "Mathematics".obs;
  var totalDays = 8.obs;
  var totalHours = 24.obs;
  var progress = 0.65.obs;

  var dailyTasks = [
    {"title": "Review Basics", "hint": "Read summaries", "done": true},
    {"title": "Review Basics", "hint": "Write key points", "done": false},
    {"title": "Deep Study", "hint": "Solve exercises", "done": false},
    {"title": "Deep Study", "hint": "Review mistakes", "done": false},
  ].obs;

  void toggleTask(int index) {
    dailyTasks[index]["done"] = !(dailyTasks[index]["done"] as bool);

    dailyTasks.refresh();

    _updateProgress();
  }

  void _updateProgress() {
    int doneCount = dailyTasks.where((task) => task["done"] == true).length;

    progress.value = doneCount / dailyTasks.length;
  }
}
