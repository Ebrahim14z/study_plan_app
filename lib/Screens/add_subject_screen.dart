import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_palnner_app/Controllers/add_subject_controller.dart';

class AddSubjectScreen extends StatelessWidget {
  const AddSubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddSubjectController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Subject"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Subject Name
            TextField(
              controller: controller.nameController,
              decoration: InputDecoration(
                labelText: "Subject Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Exam Date
            Obx(
              () => GestureDetector(
                onTap: () => controller.pickDate(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        controller.selectedDate.value == null
                            ? "Select Exam Date"
                            : "${controller.selectedDate.value!.day}/${controller.selectedDate.value!.month}/${controller.selectedDate.value!.year}",
                      ),
                      const Icon(Icons.calendar_today),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Hours per Day
            Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Hours per Day"),
                  Slider(
                    value: controller.hoursPerDay.value,
                    min: 1,
                    max: 8,
                    divisions: 7,
                    label: "${controller.hoursPerDay.value.toInt()} h",
                    activeColor: const Color(0xFF1D9E75),
                    onChanged: (value) {
                      controller.hoursPerDay.value = value;
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// Difficulty
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: ["Easy", "Medium", "Hard"].map((level) {
                  final isSelected = controller.difficulty.value == level;

                  return Expanded(
                    child: GestureDetector(
                      onTap: () => controller.difficulty.value = level,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFE1F5EE)
                              : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          level,
                          style: TextStyle(
                            color: isSelected
                                ? const Color(0xFF1D9E75)
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const Spacer(),

            /// Calculate Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1D9E75),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: controller.calculatePlan,
                child: const Text("Generate Plan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
