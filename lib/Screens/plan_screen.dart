import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/plan_controller.dart';

class PlanScreen extends StatelessWidget {
  const PlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PlanController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Plan"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Header Card
            Obx(
              () => Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.subjectName.value,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      "${controller.totalDays.value} days · ${controller.totalHours.value} total hours",
                      style: const TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 10),

                    LinearProgressIndicator(
                      value: controller.progress.value,
                      color: const Color(0xFF1D9E75),
                      backgroundColor: Colors.grey.shade200,
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "${(controller.progress.value * 100).toInt()}% completed",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Daily Tasks
            Expanded(
              child: Obx(
                () => ListView.builder(
                  itemCount: controller.dailyTasks.length,
                  itemBuilder: (context, index) {
                    final task = controller.dailyTasks[index];

                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Checkbox(
                        value: task["done"] as bool,
                        activeColor: const Color(0xFF1D9E75),
                        onChanged: (_) => controller.toggleTask(index),
                      ),
                      title: Text(task["title"] as String),
                      subtitle: Text(task["hint"] as String),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
