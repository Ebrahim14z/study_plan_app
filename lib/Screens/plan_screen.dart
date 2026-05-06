// lib/screens/plan_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_palnner_app/Controllers/plan_controller.dart';

class PlanScreen extends StatelessWidget {
  const PlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PlanController());

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Obx(
          () => Text(
            controller.subject.name,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111111),
            ),
          ),
        ),
        backgroundColor: const Color(0xFFF8F9FA),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE8E6DF), width: 0.8),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 16,
              color: Color(0xFF111111),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Header Card
          Obx(() => _buildHeaderCard(controller)),

          // Day Selector
          _buildDaySelector(controller),

          // Tasks
          Expanded(
            child: Obx(() {
              final tasks = controller.todayTasks;
              if (tasks.isEmpty) return _emptyDay();
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                itemCount: tasks.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  return Obx(() => _buildTaskCard(tasks[index], controller));
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCard(PlanController controller) {
    final color = Color(controller.subject.color);

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 4, 20, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE8E6DF), width: 0.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  controller.subject.name[0],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.subject.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF111111),
                      ),
                    ),
                    Text(
                      "${controller.subject.daysLeft} days · "
                      "${controller.subject.totalHours.toStringAsFixed(0)} total hours",
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF888780),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "${(controller.progress * 100).toInt()}%",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: controller.progress,
              minHeight: 6,
              color: color,
              backgroundColor: color.withOpacity(0.1),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "${controller.completedCount} of ${controller.allTasks.length} sessions completed",
            style: const TextStyle(fontSize: 12, color: Color(0xFF888780)),
          ),
        ],
      ),
    );
  }

  Widget _buildDaySelector(PlanController controller) {
    return SizedBox(
      height: 56,
      child: Obx(
        () => ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 4),
          itemCount: controller.dayPlans.length,
          itemBuilder: (context, index) {
            final isSelected = controller.selectedDay.value == index;
            final isToday = index == 0;
            return GestureDetector(
              onTap: () => controller.selectedDay.value = index,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF1D9E75) : Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF1D9E75)
                        : const Color(0xFFE8E6DF),
                    width: 0.8,
                  ),
                ),
                child: Text(
                  isToday ? "Today" : "Day ${index + 1}",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isSelected ? Colors.white : const Color(0xFF888780),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTaskCard(StudyTask task, PlanController controller) {
    final isDone = task.done.value;
    final phaseColor = controller.phaseColor(task.phase);
    final phaseBg = controller.phaseBg(task.phase);

    return GestureDetector(
      onTap: () => controller.toggleTask(task),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDone ? const Color(0xFFE1F5EE) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDone ? const Color(0xFF5DCAA5) : const Color(0xFFE8E6DF),
            width: isDone ? 1.2 : 0.8,
          ),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isDone ? const Color(0xFF1D9E75) : Colors.transparent,
                borderRadius: BorderRadius.circular(7),
                border: Border.all(
                  color: isDone
                      ? const Color(0xFF1D9E75)
                      : const Color(0xFFD3D1C7),
                  width: 1.5,
                ),
              ),
              child: isDone
                  ? const Icon(
                      Icons.check_rounded,
                      size: 14,
                      color: Colors.white,
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                task.title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isDone
                      ? const Color(0xFF0F6E56)
                      : const Color(0xFF111111),
                  decoration: isDone ? TextDecoration.lineThrough : null,
                  decorationColor: const Color(0xFF0F6E56),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: phaseBg,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                task.phase,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: phaseColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyDay() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFE1F5EE),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.check_circle_outline_rounded,
              color: Color(0xFF1D9E75),
              size: 28,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "All done for this day!",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111111),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Select another day to continue",
            style: TextStyle(fontSize: 13, color: Color(0xFF888780)),
          ),
        ],
      ),
    );
  }
}
