// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:study_palnner_app/Controllers/add_subject_controller.dart';

// class AddSubjectScreen extends StatelessWidget {
//   const AddSubjectScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(AddSubjectController());

//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FA),
//       appBar: AppBar(
//         title: const Text(
//           "Add Subject",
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
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// Subject Name
//                   _sectionLabel("Subject Name"),
//                   const SizedBox(height: 8),
//                   TextField(
//                     controller: controller.nameController,
//                     style: const TextStyle(
//                       fontSize: 15,
//                       color: Color(0xFF111111),
//                     ),
//                     decoration: InputDecoration(
//                       hintText: "e.g. Mathematics, Physics...",
//                       hintStyle: const TextStyle(
//                         color: Color(0xFFB4B2A9),
//                         fontSize: 14,
//                       ),
//                       filled: true,
//                       fillColor: Colors.white,
//                       prefixIcon: const Icon(
//                         Icons.book_outlined,
//                         color: Color(0xFF1D9E75),
//                         size: 20,
//                       ),
//                       contentPadding: const EdgeInsets.symmetric(
//                         vertical: 14,
//                         horizontal: 16,
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(
//                           color: Color(0xFFE8E6DF),
//                           width: 0.8,
//                         ),
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(
//                           color: Color(0xFFE8E6DF),
//                           width: 0.8,
//                         ),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: const BorderSide(
//                           color: Color(0xFF1D9E75),
//                           width: 1.5,
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   /// Exam Date
//                   _sectionLabel("Exam Date"),
//                   const SizedBox(height: 8),
//                   Obx(
//                     () => GestureDetector(
//                       onTap: () => controller.pickDate(context),
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                           vertical: 14,
//                           horizontal: 16,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                             color: controller.selectedDate.value != null
//                                 ? const Color(0xFF1D9E75)
//                                 : const Color(0xFFE8E6DF),
//                             width: controller.selectedDate.value != null
//                                 ? 1.5
//                                 : 0.8,
//                           ),
//                         ),
//                         child: Row(
//                           children: [
//                             Icon(
//                               Icons.calendar_month_rounded,
//                               size: 20,
//                               color: controller.selectedDate.value != null
//                                   ? const Color(0xFF1D9E75)
//                                   : const Color(0xFFB4B2A9),
//                             ),
//                             const SizedBox(width: 12),
//                             Expanded(
//                               child: Text(
//                                 controller.formattedDate,
//                                 style: TextStyle(
//                                   fontSize: 15,
//                                   color: controller.selectedDate.value != null
//                                       ? const Color(0xFF111111)
//                                       : const Color(0xFFB4B2A9),
//                                 ),
//                               ),
//                             ),
//                             if (controller.selectedDate.value != null)
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 3,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFFE1F5EE),
//                                   borderRadius: BorderRadius.circular(6),
//                                 ),
//                                 child: Text(
//                                   "${controller.daysUntilExam} days left",
//                                   style: const TextStyle(
//                                     fontSize: 11,
//                                     fontWeight: FontWeight.w600,
//                                     color: Color(0xFF0F6E56),
//                                   ),
//                                 ),
//                               ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   /// Hours per Day
//                   Obx(
//                     () => Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             _sectionLabel("Hours per Day"),
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 12,
//                                 vertical: 4,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFFE1F5EE),
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Text(
//                                 "${controller.hoursPerDay.value.toInt()} h",
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w700,
//                                   color: Color(0xFF0F6E56),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 4),
//                         SliderTheme(
//                           data: SliderTheme.of(context).copyWith(
//                             activeTrackColor: const Color(0xFF1D9E75),
//                             inactiveTrackColor: const Color(0xFFD3D1C7),
//                             thumbColor: const Color(0xFF1D9E75),
//                             overlayColor: const Color(0x201D9E75),
//                             trackHeight: 4,
//                             thumbShape: const RoundSliderThumbShape(
//                               enabledThumbRadius: 10,
//                             ),
//                           ),
//                           child: Slider(
//                             value: controller.hoursPerDay.value,
//                             min: 1,
//                             max: 8,
//                             divisions: 7,
//                             onChanged: (v) => controller.hoursPerDay.value = v,
//                           ),
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: List.generate(
//                             8,
//                             (i) => Text(
//                               "${i + 1}",
//                               style: const TextStyle(
//                                 fontSize: 11,
//                                 color: Color(0xFFB4B2A9),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   /// Difficulty
//                   _sectionLabel("Difficulty Level"),
//                   const SizedBox(height: 8),
//                   Obx(
//                     () => Row(
//                       children: [
//                         _difficultyChip(
//                           label: "Easy",
//                           emoji: "🟢",
//                           selectedDifficulty: controller.difficulty.value,
//                           onTap: () => controller.difficulty.value = "Easy",
//                           selectedColor: const Color(0xFF1D9E75),
//                           selectedBg: const Color(0xFFE1F5EE),
//                         ),
//                         const SizedBox(width: 8),
//                         _difficultyChip(
//                           label: "Medium",
//                           emoji: "🟡",
//                           selectedDifficulty: controller.difficulty.value,
//                           onTap: () => controller.difficulty.value = "Medium",
//                           selectedColor: const Color(0xFFBA7517),
//                           selectedBg: const Color(0xFFFAEEDA),
//                         ),
//                         const SizedBox(width: 8),
//                         _difficultyChip(
//                           label: "Hard",
//                           emoji: "🔴",
//                           selectedDifficulty: controller.difficulty.value,
//                           onTap: () => controller.difficulty.value = "Hard",
//                           selectedColor: const Color(0xFF993C1D),
//                           selectedBg: const Color(0xFFFAECE7),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ),

//           /// Generate Button — fixed at bottom
//           Container(
//             padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
//             decoration: const BoxDecoration(
//               color: Color(0xFFF8F9FA),
//               border: Border(
//                 top: BorderSide(color: Color(0xFFE8E6DF), width: 0.8),
//               ),
//             ),
//             child: SizedBox(
//               width: double.infinity,
//               height: 54,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF1D9E75),
//                   foregroundColor: Colors.white,
//                   elevation: 0,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(14),
//                   ),
//                 ),
//                 onPressed: controller.calculatePlan,
//                 child: const Text(
//                   "Generate Plan",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _sectionLabel(String text) {
//     return Text(
//       text,
//       style: const TextStyle(
//         fontSize: 13,
//         fontWeight: FontWeight.w600,
//         color: Color(0xFF444441),
//       ),
//     );
//   }

//   Widget _difficultyChip({
//     required String label,
//     required String emoji,
//     required String selectedDifficulty,
//     required VoidCallback onTap,
//     required Color selectedColor,
//     required Color selectedBg,
//   }) {
//     final isSelected = selectedDifficulty == label;
//     return Expanded(
//       child: GestureDetector(
//         onTap: onTap,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 180),
//           padding: const EdgeInsets.symmetric(vertical: 11),
//           decoration: BoxDecoration(
//             color: isSelected ? selectedBg : Colors.white,
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(
//               color: isSelected ? selectedColor : const Color(0xFFE8E6DF),
//               width: isSelected ? 1.5 : 0.8,
//             ),
//           ),
//           alignment: Alignment.center,
//           child: Text(
//             "$emoji $label",
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
//               color: isSelected ? selectedColor : const Color(0xFF888780),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// lib/screens/add_subject_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_palnner_app/Controllers/add_subject_controller.dart';
import 'package:study_palnner_app/config/difficulty_config.dart';

class AddSubjectScreen extends StatelessWidget {
  const AddSubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddSubjectController());

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          "Add Subject",
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111111),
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
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Subject Name
                  _sectionLabel("Subject Name"),
                  const SizedBox(height: 8),
                  TextField(
                    controller: controller.nameController,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Color(0xFF111111),
                    ),
                    onChanged: (_) => controller.updateSummary(),
                    decoration: InputDecoration(
                      hintText: "e.g. Mathematics, Physics...",
                      hintStyle: const TextStyle(
                        color: Color(0xFFB4B2A9),
                        fontSize: 14,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: const Icon(
                        Icons.book_outlined,
                        color: Color(0xFF1D9E75),
                        size: 20,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color(0xFFE8E6DF),
                          width: 0.8,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color(0xFFE8E6DF),
                          width: 0.8,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color(0xFF1D9E75),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Exam Date
                  _sectionLabel("Exam Date"),
                  const SizedBox(height: 8),
                  Obx(
                    () => GestureDetector(
                      onTap: () => controller.pickDate(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: controller.selectedDate.value != null
                                ? const Color(0xFF1D9E75)
                                : const Color(0xFFE8E6DF),
                            width: controller.selectedDate.value != null
                                ? 1.5
                                : 0.8,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_month_rounded,
                              size: 20,
                              color: controller.selectedDate.value != null
                                  ? const Color(0xFF1D9E75)
                                  : const Color(0xFFB4B2A9),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                controller.formattedDate,
                                style: TextStyle(
                                  fontSize: 15,
                                  color: controller.selectedDate.value != null
                                      ? const Color(0xFF111111)
                                      : const Color(0xFFB4B2A9),
                                ),
                              ),
                            ),
                            if (controller.selectedDate.value != null)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE1F5EE),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  "${controller.daysUntilExam} days left",
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF0F6E56),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Hours per Day
                  Obx(
                    () => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _sectionLabel("Hours per Day"),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE1F5EE),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "${controller.hoursPerDay.value.toInt()} h",
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0F6E56),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: const Color(0xFF1D9E75),
                            inactiveTrackColor: const Color(0xFFD3D1C7),
                            thumbColor: const Color(0xFF1D9E75),
                            overlayColor: const Color(0x201D9E75),
                            trackHeight: 4,
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 10,
                            ),
                          ),
                          child: Slider(
                            value: controller.hoursPerDay.value,
                            min: 1,
                            max: 8,
                            divisions: 7,
                            onChanged: (v) => controller.setHours(v),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(
                            8,
                            (i) => Text(
                              "${i + 1}",
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFFB4B2A9),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Difficulty
                  _sectionLabel("Difficulty Level"),
                  const SizedBox(height: 8),
                  Obx(
                    () => Row(
                      children: [
                        _difficultyChip(
                          label: "Easy",
                          emoji: "🟢",
                          selected:
                              controller.difficulty.value == Difficulty.easy,
                          onTap: () =>
                              controller.setDifficulty(Difficulty.easy),
                          selectedColor: const Color(0xFF1D9E75),
                          selectedBg: const Color(0xFFE1F5EE),
                        ),
                        const SizedBox(width: 8),
                        _difficultyChip(
                          label: "Medium",
                          emoji: "🟡",
                          selected:
                              controller.difficulty.value == Difficulty.medium,
                          onTap: () =>
                              controller.setDifficulty(Difficulty.medium),
                          selectedColor: const Color(0xFFBA7517),
                          selectedBg: const Color(0xFFFAEEDA),
                        ),
                        const SizedBox(width: 8),
                        _difficultyChip(
                          label: "Hard",
                          emoji: "🔴",
                          selected:
                              controller.difficulty.value == Difficulty.hard,
                          onTap: () =>
                              controller.setDifficulty(Difficulty.hard),
                          selectedColor: const Color(0xFF993C1D),
                          selectedBg: const Color(0xFFFAECE7),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Plan Summary — بيظهر تلقائي بعد اختيار التاريخ
                  Obx(() {
                    final summary = controller.planSummary.value;
                    if (summary == null) return const SizedBox.shrink();

                    return AnimatedOpacity(
                      opacity: 1,
                      duration: const Duration(milliseconds: 300),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE1F5EE),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: const Color(0xFF5DCAA5),
                            width: 0.8,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header
                            Row(
                              children: [
                                const Icon(
                                  Icons.auto_awesome_rounded,
                                  size: 16,
                                  color: Color(0xFF0F6E56),
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  "Plan Summary",
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF0F6E56),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 14),

                            // 1️⃣ 2️⃣ 3️⃣ الأرقام الرئيسية
                            Row(
                              children: [
                                _summaryStatItem(
                                  value: "${summary['daysLeft']}",
                                  label: "Days left",
                                ),
                                _summaryDivider(),
                                _summaryStatItem(
                                  value: "${summary['totalHours']} h",
                                  label: "Total hours",
                                ),
                                _summaryDivider(),
                                _summaryStatItem(
                                  value: "${summary['hoursPerDay']} h",
                                  label: "Per day",
                                ),
                              ],
                            ),

                            const SizedBox(height: 14),

                            // خط فاصل
                            Container(
                              height: 0.8,
                              color: const Color(0xFF5DCAA5),
                            ),

                            const SizedBox(height: 12),

                            // 4️⃣ المراحل
                            const Text(
                              "Study phases",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF5DCAA5),
                              ),
                            ),
                            const SizedBox(height: 8),

                            _phaseRow(
                              label: "Review Basics",
                              days:
                                  "${(summary['phases'] as Map)['Review Basics']} days",
                              color: const Color(0xFF1D9E75),
                              bg: const Color(0xFFB8E8D6),
                            ),
                            const SizedBox(height: 6),
                            _phaseRow(
                              label: "Deep Study",
                              days:
                                  "${(summary['phases'] as Map)['Deep Study']} days",
                              color: const Color(0xFF534AB7),
                              bg: const Color(0xFFCECBF6),
                            ),
                            const SizedBox(height: 6),
                            _phaseRow(
                              label: "Final Review",
                              days:
                                  "${(summary['phases'] as Map)['Final Review']} days",
                              color: const Color(0xFFBA7517),
                              bg: const Color(0xFFFAC775),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          /// Generate Button
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            decoration: const BoxDecoration(
              color: Color(0xFFF8F9FA),
              border: Border(
                top: BorderSide(color: Color(0xFFE8E6DF), width: 0.8),
              ),
            ),
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1D9E75),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: controller.calculatePlan,
                child: const Text(
                  "Generate Plan",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Helpers ──────────────────────────────────────────

  Widget _sectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Color(0xFF444441),
      ),
    );
  }

  Widget _difficultyChip({
    required String label,
    required String emoji,
    required bool selected,
    required VoidCallback onTap,
    required Color selectedColor,
    required Color selectedBg,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: selected ? selectedBg : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: selected ? selectedColor : const Color(0xFFE8E6DF),
              width: selected ? 1.5 : 0.8,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            "$emoji $label",
            style: TextStyle(
              fontSize: 13,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: selected ? selectedColor : const Color(0xFF888780),
            ),
          ),
        ),
      ),
    );
  }

  Widget _summaryStatItem({required String value, required String label}) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F6E56),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Color(0xFF5DCAA5)),
          ),
        ],
      ),
    );
  }

  Widget _summaryDivider() {
    return Container(width: 0.8, height: 36, color: const Color(0xFF5DCAA5));
  }

  Widget _phaseRow({
    required String label,
    required String days,
    required Color color,
    required Color bg,
  }) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF0F6E56)),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            days,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}
