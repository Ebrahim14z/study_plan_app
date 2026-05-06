// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:study_palnner_app/Controllers/settings_controller.dart';

// class SettingsScreen extends StatelessWidget {
//   const SettingsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(SettingsController());

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Settings"),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         foregroundColor: Colors.black,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             /// Profile Section
//             Row(
//               children: [
//                 Container(
//                   width: 50,
//                   height: 50,
//                   decoration: const BoxDecoration(
//                     color: Color(0xFFE1F5EE),
//                     shape: BoxShape.circle,
//                   ),
//                   alignment: Alignment.center,
//                   child: const Text(
//                     "AM",
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF1D9E75),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     Text(
//                       "Ahmed Mohamed",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       "High School Student",
//                       style: TextStyle(color: Colors.grey),
//                     ),
//                   ],
//                 ),
//               ],
//             ),

//             const SizedBox(height: 30),

//             /// Settings Card
//             Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: Colors.grey.shade300),
//               ),
//               child: Column(
//                 children: [
//                   /// Notifications Toggle
//                   Obx(
//                     () => SwitchListTile(
//                       title: const Text("Notifications"),
//                       value: controller.notificationsEnabled.value,
//                       activeColor: const Color(0xFF1D9E75),
//                       onChanged: (value) {
//                         controller.notificationsEnabled.value = value;
//                       },
//                     ),
//                   ),

//                   const Divider(height: 1),

//                   /// Reminder Time
//                   Obx(
//                     () => ListTile(
//                       title: const Text("Reminder Time"),
//                       subtitle: Text(controller.reminderTime.value),
//                       trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//                       onTap: () => controller.pickTime(context),
//                     ),
//                   ),

//                   const Divider(height: 1),

//                   /// Language
//                   Obx(
//                     () => ListTile(
//                       title: const Text("Language"),
//                       subtitle: Text(controller.language.value),
//                       trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//                       onTap: controller.changeLanguage,
//                     ),
//                   ),

//                   const Divider(height: 1),

//                   /// Dark Mode Toggle
//                   Obx(
//                     () => SwitchListTile(
//                       title: const Text("Dark Mode"),
//                       value: controller.darkMode.value,
//                       activeColor: const Color(0xFF1D9E75),
//                       onChanged: (value) {
//                         controller.toggleTheme(value);
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 20),

//             /// Danger Zone
//             Container(
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: Colors.red.shade200),
//               ),
//               child: TextButton(
//                 onPressed: controller.clearAllData,
//                 child: const Text(
//                   "Delete All Data",
//                   style: TextStyle(color: Colors.red),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_palnner_app/Controllers/home_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
              "Settings",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111111),
              ),
            ),
            const SizedBox(height: 20),

            // Profile Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE8E6DF), width: 0.8),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE1F5EE),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: Obx(
                      () => Text(
                        controller.userName.value.isNotEmpty
                            ? controller.userName.value[0].toUpperCase()
                            : "?",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F6E56),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Obx(
                    () => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller.userName.value,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF111111),
                          ),
                        ),
                        const Text(
                          "Student",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF888780),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Settings List
            _settingsGroup([
              _settingRow(
                icon: Icons.notifications_rounded,
                iconBg: const Color(0xFFFAEEDA),
                iconColor: const Color(0xFFBA7517),
                title: "Reminders",
                trailing: Switch(
                  value: true,
                  onChanged: (_) {},
                  activeColor: const Color(0xFF1D9E75),
                ),
              ),
              _settingRow(
                icon: Icons.language_rounded,
                iconBg: const Color(0xFFE6F1FB),
                iconColor: const Color(0xFF378ADD),
                title: "Language",
                trailing: const Text(
                  "English",
                  style: TextStyle(fontSize: 13, color: Color(0xFF888780)),
                ),
              ),
              _settingRow(
                icon: Icons.dark_mode_rounded,
                iconBg: const Color(0xFFF1EFE8),
                iconColor: const Color(0xFF5F5E5A),
                title: "Dark Mode",
                trailing: Switch(
                  value: false,
                  onChanged: (_) {},
                  activeColor: const Color(0xFF1D9E75),
                ),
              ),
            ]),

            const SizedBox(height: 16),

            _settingsGroup([
              _settingRow(
                icon: Icons.delete_outline_rounded,
                iconBg: const Color(0xFFFCEBEB),
                iconColor: const Color(0xFFE24B4A),
                title: "Clear All Data",
                titleColor: const Color(0xFFE24B4A),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: Color(0xFFB4B2A9),
                ),
                onTap: () => _confirmClear(controller),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _settingsGroup(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE8E6DF), width: 0.8),
      ),
      child: Column(
        children: children.asMap().entries.map((e) {
          final isLast = e.key == children.length - 1;
          return Column(
            children: [
              e.value,
              if (!isLast)
                const Divider(
                  height: 1,
                  thickness: 0.5,
                  indent: 52,
                  color: Color(0xFFE8E6DF),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _settingRow({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    Color? titleColor,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(icon, size: 17, color: iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: titleColor ?? const Color(0xFF111111),
                ),
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }

  void _confirmClear(HomeController controller) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          "Clear All Data",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        content: const Text(
          "This will delete all your subjects and plans.",
          style: TextStyle(fontSize: 14, color: Color(0xFF888780)),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Color(0xFF888780)),
            ),
          ),
          TextButton(
            onPressed: () {
              controller.subjects.clear();
              Get.back();
            },
            child: const Text(
              "Clear",
              style: TextStyle(
                color: Color(0xFFE24B4A),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
