import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/progress_controller.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProgressController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Progress"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Top Stats
            Obx(
              () => Row(
                children: [
                  Expanded(
                    child: _statCard(
                      title: "Study Hours",
                      value: "${controller.weeklyHours.value} h",
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: _statCard(
                      title: "Streak",
                      value: "${controller.streakDays.value} 🔥",
                      highlight: true,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// Subject Progress
            Obx(
              () => Column(
                children: controller.subjectsProgress.map((subject) {
                  final progress = subject["progress"] as double;
                  final color = Color(subject["color"] as int);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(subject["name"] as String),
                        const SizedBox(height: 6),
                        LinearProgressIndicator(
                          value: progress,
                          color: color,
                          backgroundColor: Colors.grey.shade200,
                        ),
                        const SizedBox(height: 4),
                        Text("${(progress * 100).toInt()}%"),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            /// Weekly Chart
            Obx(
              () => Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Weekly Overview"),
                    const SizedBox(height: 10),

                    SizedBox(
                      height: 80,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: controller.weeklyBars.map((value) {
                          return Expanded(
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              height: 80 * value,
                              decoration: BoxDecoration(
                                color: const Color(0xFF1D9E75),
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(6),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard({
    required String title,
    required String value,
    bool highlight = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: highlight ? const Color(0xFFE1F5EE) : Colors.grey.shade100,
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: highlight ? const Color(0xFF1D9E75) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
