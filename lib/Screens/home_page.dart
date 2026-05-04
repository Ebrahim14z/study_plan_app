import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_palnner_app/Controllers/home_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    return Scaffold(
      backgroundColor: Colors.white,

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1D9E75),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: "My Plan",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Progress",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Greeting
              Obx(
                () => Text(
                  "Hello, ${controller.userName.value}",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 4),

              Obx(
                () => Text(
                  "You have ${controller.subjectsCount.value} active subjects",
                  style: const TextStyle(color: Colors.grey),
                ),
              ),

              const SizedBox(height: 20),

              /// Top Cards
              Row(
                children: [
                  /// Nearest Exam
                  Expanded(
                    child: Obx(
                      () => _infoCard(
                        title: "Nearest Exam",
                        mainValue: "${controller.nearestExamDays.value} days",
                        subValue: controller.nearestExamSubject.value,
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  /// Today Hours
                  Expanded(
                    child: Obx(
                      () => _infoCard(
                        title: "Today's Study",
                        mainValue: "${controller.todayHours.value} h",
                        subValue:
                            "Completed: ${controller.completedToday.value} h",
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// Subjects List
              Expanded(
                child: Obx(
                  () => ListView.builder(
                    itemCount: controller.subjects.length,
                    itemBuilder: (context, index) {
                      final subject = controller.subjects[index];

                      return _subjectCard(
                        name: subject["name"] as String,
                        days: subject["days"] as int,
                        hours: subject["hoursPerDay"] as int,
                        progress: subject["progress"] as double,
                        color: Color(subject["color"] as int),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard({
    required String title,
    required String mainValue,
    required String subValue,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 6),
          Text(
            mainValue,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(subValue, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _subjectCard({
    required String name,
    required int days,
    required int hours,
    required double progress,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 6, backgroundColor: color),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  "$days days · $hours h/day",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(
                  value: progress,
                  color: color,
                  backgroundColor: Colors.grey.shade200,
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          Text(
            "${(progress * 100).toInt()}%",
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
