// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/progress_controller.dart';

// class ProgressScreen extends StatelessWidget {
//   const ProgressScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(ProgressController());

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Progress"),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         foregroundColor: Colors.black,
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             /// Top Stats
//             Obx(
//               () => Row(
//                 children: [
//                   Expanded(
//                     child: _statCard(
//                       title: "Study Hours",
//                       value: "${controller.weeklyHours.value} h",
//                     ),
//                   ),

//                   const SizedBox(width: 10),

//                   Expanded(
//                     child: _statCard(
//                       title: "Streak",
//                       value: "${controller.streakDays.value} 🔥",
//                       highlight: true,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 20),

//             /// Subject Progress
//             Obx(
//               () => Column(
//                 children: controller.subjectsProgress.map((subject) {
//                   final progress = subject["progress"] as double;
//                   final color = Color(subject["color"] as int);

//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 12),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(subject["name"] as String),
//                         const SizedBox(height: 6),
//                         LinearProgressIndicator(
//                           value: progress,
//                           color: color,
//                           backgroundColor: Colors.grey.shade200,
//                         ),
//                         const SizedBox(height: 4),
//                         Text("${(progress * 100).toInt()}%"),
//                       ],
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ),

//             const SizedBox(height: 20),

//             /// Weekly Chart
//             Obx(
//               () => Container(
//                 padding: const EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.grey.shade300),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text("Weekly Overview"),
//                     const SizedBox(height: 10),

//                     SizedBox(
//                       height: 80,
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: controller.weeklyBars.map((value) {
//                           return Expanded(
//                             child: Container(
//                               margin: const EdgeInsets.symmetric(horizontal: 4),
//                               height: 80 * value,
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFF1D9E75),
//                                 borderRadius: const BorderRadius.vertical(
//                                   top: Radius.circular(6),
//                                 ),
//                               ),
//                             ),
//                           );
//                         }).toList(),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _statCard({
//     required String title,
//     required String value,
//     bool highlight = false,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         color: highlight ? const Color(0xFFE1F5EE) : Colors.grey.shade100,
//       ),
//       child: Column(
//         children: [
//           Text(title, style: const TextStyle(color: Colors.grey)),
//           const SizedBox(height: 6),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: highlight ? const Color(0xFF1D9E75) : Colors.black,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_palnner_app/Controllers/home_controller.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Progress",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111111),
              ),
            ),
            const SizedBox(height: 20),

            // Stats Row
            Obx(() {
              final total =
                  controller.subjects.fold<double>(
                    0,
                    (sum, s) => sum + s.progress.value,
                  ) /
                  (controller.subjects.isEmpty
                      ? 1
                      : controller.subjects.length);
              return Row(
                children: [
                  Expanded(
                    child: _statCard(
                      "Overall",
                      "${(total * 100).toInt()}%",
                      const Color(0xFF1D9E75),
                      const Color(0xFFE1F5EE),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _statCard(
                      "Subjects",
                      "${controller.subjectsCount}",
                      const Color(0xFF534AB7),
                      const Color(0xFFEEEDFE),
                    ),
                  ),
                ],
              );
            }),

            const SizedBox(height: 24),
            const Text(
              "Per Subject",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF111111),
              ),
            ),
            const SizedBox(height: 12),

            Obx(
              () => Column(
                children: controller.subjects.map((s) {
                  final color = Color(s.color);
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFFE8E6DF),
                        width: 0.8,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              s.name,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF111111),
                              ),
                            ),
                            Text(
                              "${(s.progress.value * 100).toInt()}%",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: color,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: LinearProgressIndicator(
                            value: s.progress.value,
                            minHeight: 8,
                            color: color,
                            backgroundColor: color.withOpacity(0.1),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "${s.daysLeft} days left · ${s.hoursPerDay} h/day",
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF888780),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String label, String value, Color color, Color bg) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color.withOpacity(0.8),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
