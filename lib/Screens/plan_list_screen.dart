// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:study_palnner_app/Controllers/plan_controller.dart';

// class PlanScreen extends StatelessWidget {
//   const PlanScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(PlanController());

//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FA),
//       appBar: AppBar(
//         title: const Text(
//           "My Plan",
//           style: TextStyle(
//             fontSize: 17,
//             fontWeight: FontWeight.w600,
//             color: Color(0xFF111111),
//           ),
//         ),
//         backgroundColor: const Color(0xFFF8F9FA),
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         leading: GestureDetector(
//           onTap: () => Get.back(),
//           child: Container(
//             margin: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(color: const Color(0xFFE8E6DF), width: 0.8),
//             ),
//             child: const Icon(
//               Icons.arrow_back_ios_new_rounded,
//               size: 16,
//               color: Color(0xFF111111),
//             ),
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//           /// Subject Header Card
//           Obx(() => _buildHeaderCard(controller)),

//           /// Day Selector
//           _buildDaySelector(controller),

//           /// Tasks List
//           Expanded(
//             child: Obx(() {
//               final tasks = controller.todayTasks;
//               if (tasks.isEmpty) return _emptyDay();
//               return ListView.separated(
//                 padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
//                 itemCount: tasks.length,
//                 separatorBuilder: (_, __) => const SizedBox(height: 10),
//                 itemBuilder: (context, index) {
//                   return Obx(() => _buildTaskCard(tasks[index], controller));
//                 },
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeaderCard(PlanController controller) {
//     final subject = controller.subject;
//     final color = Color(subject.color);

//     return Container(
//       margin: const EdgeInsets.fromLTRB(20, 4, 20, 0),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFFE8E6DF), width: 0.8),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 36,
//                 height: 36,
//                 decoration: BoxDecoration(
//                   color: color.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 alignment: Alignment.center,
//                 child: Text(
//                   subject.name[0],
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                     color: color,
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       subject.name,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700,
//                         color: Color(0xFF111111),
//                       ),
//                     ),
//                     Text(
//                       "${subject.daysLeft} days · ${subject.totalHours} total hours",
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: Color(0xFF888780),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 10,
//                   vertical: 4,
//                 ),
//                 decoration: BoxDecoration(
//                   color: color.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Text(
//                   "${(controller.progress * 100).toInt()}%",
//                   style: TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w700,
//                     color: color,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           ClipRRect(
//             borderRadius: BorderRadius.circular(99),
//             child: LinearProgressIndicator(
//               value: controller.progress,
//               minHeight: 6,
//               color: color,
//               backgroundColor: color.withOpacity(0.1),
//             ),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             "${controller.completedCount} of ${controller.tasks.length} sessions completed",
//             style: const TextStyle(fontSize: 12, color: Color(0xFF888780)),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDaySelector(PlanController controller) {
//     return SizedBox(
//       height: 64,
//       child: Obx(
//         () => ListView.builder(
//           scrollDirection: Axis.horizontal,
//           padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
//           itemCount: controller.subject.daysLeft,
//           itemBuilder: (context, index) {
//             final isSelected = controller.selectedDay.value == index;
//             final isToday = index == 0;
//             return GestureDetector(
//               onTap: () => controller.selectedDay.value = index,
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 180),
//                 margin: const EdgeInsets.only(right: 8),
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 14,
//                   vertical: 6,
//                 ),
//                 decoration: BoxDecoration(
//                   color: isSelected ? const Color(0xFF1D9E75) : Colors.white,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(
//                     color: isSelected
//                         ? const Color(0xFF1D9E75)
//                         : const Color(0xFFE8E6DF),
//                     width: 0.8,
//                   ),
//                 ),
//                 child: Text(
//                   isToday ? "Today" : "Day ${index + 1}",
//                   style: TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w500,
//                     color: isSelected ? Colors.white : const Color(0xFF888780),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   Widget _buildTaskCard(StudyTask task, PlanController controller) {
//     final isDone = task.done.value;

//     return GestureDetector(
//       onTap: () => controller.toggleTask(task),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: isDone ? const Color(0xFFE1F5EE) : Colors.white,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(
//             color: isDone ? const Color(0xFF5DCAA5) : const Color(0xFFE8E6DF),
//             width: isDone ? 1.2 : 0.8,
//           ),
//         ),
//         child: Row(
//           children: [
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 200),
//               width: 24,
//               height: 24,
//               decoration: BoxDecoration(
//                 color: isDone ? const Color(0xFF1D9E75) : Colors.transparent,
//                 borderRadius: BorderRadius.circular(7),
//                 border: Border.all(
//                   color: isDone
//                       ? const Color(0xFF1D9E75)
//                       : const Color(0xFFD3D1C7),
//                   width: 1.5,
//                 ),
//               ),
//               child: isDone
//                   ? const Icon(
//                       Icons.check_rounded,
//                       size: 14,
//                       color: Colors.white,
//                     )
//                   : null,
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     task.title,
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                       color: isDone
//                           ? const Color(0xFF0F6E56)
//                           : const Color(0xFF111111),
//                       decoration: isDone
//                           ? TextDecoration.lineThrough
//                           : TextDecoration.none,
//                       decorationColor: const Color(0xFF0F6E56),
//                     ),
//                   ),
//                   const SizedBox(height: 3),
//                   Text(
//                     task.hint,
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: isDone
//                           ? const Color(0xFF5DCAA5)
//                           : const Color(0xFF888780),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//               decoration: BoxDecoration(
//                 color: _phaseChipBg(task.phase),
//                 borderRadius: BorderRadius.circular(6),
//               ),
//               child: Text(
//                 task.phase,
//                 style: TextStyle(
//                   fontSize: 10,
//                   fontWeight: FontWeight.w600,
//                   color: _phaseChipColor(task.phase),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Color _phaseChipBg(String phase) {
//     switch (phase) {
//       case "Review Basics":
//         return const Color(0xFFE1F5EE);
//       case "Deep Study":
//         return const Color(0xFFEEEDFE);
//       case "Final Review":
//         return const Color(0xFFFAEEDA);
//       default:
//         return const Color(0xFFE1F5EE);
//     }
//   }

//   Color _phaseChipColor(String phase) {
//     switch (phase) {
//       case "Review Basics":
//         return const Color(0xFF0F6E56);
//       case "Deep Study":
//         return const Color(0xFF3C3489);
//       case "Final Review":
//         return const Color(0xFF633806);
//       default:
//         return const Color(0xFF0F6E56);
//     }
//   }

//   Widget _emptyDay() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             width: 56,
//             height: 56,
//             decoration: BoxDecoration(
//               color: const Color(0xFFE1F5EE),
//               borderRadius: BorderRadius.circular(16),
//             ),
//             child: const Icon(
//               Icons.check_circle_outline_rounded,
//               color: Color(0xFF1D9E75),
//               size: 28,
//             ),
//           ),
//           const SizedBox(height: 12),
//           const Text(
//             "All done for this day!",
//             style: TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w600,
//               color: Color(0xFF111111),
//             ),
//           ),
//           const SizedBox(height: 4),
//           const Text(
//             "Select another day to continue",
//             style: TextStyle(fontSize: 13, color: Color(0xFF888780)),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_palnner_app/Controllers/home_controller.dart';
import 'package:study_palnner_app/models/subject.dart';

class PlanListScreen extends StatelessWidget {
  const PlanListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Text(
              "My Plan",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111111),
              ),
            ),
          ),
          Expanded(
            child: Obx(
              () => controller.subjects.isEmpty
                  ? const Center(
                      child: Text(
                        "No subjects yet",
                        style: TextStyle(color: Color(0xFF888780)),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      itemCount: controller.subjects.length,
                      itemBuilder: (context, index) {
                        final s = controller.subjects[index];
                        return Obx(() => _planCard(s));
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _planCard(Subject subject) {
    final color = Color(subject.color);

    return GestureDetector(
      onTap: () => Get.toNamed("/plan_screen", arguments: subject),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        subject.name[0],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          subject.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF111111),
                          ),
                        ),
                        Text(
                          "${subject.daysLeft} days left",
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF888780),
                          ),
                        ),
                      ],
                    ),
                  ],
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
                    "${(subject.progress.value * 100).toInt()}%",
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
                value: subject.progress.value,
                minHeight: 6,
                color: color,
                backgroundColor: color.withOpacity(0.1),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${subject.hoursPerDay} h/day",
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF888780),
                  ),
                ),
                const Text(
                  "Tap to open plan ›",
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF1D9E75),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
