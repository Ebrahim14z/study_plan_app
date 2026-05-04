import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_palnner_app/Controllers/settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingsController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Profile Section
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE1F5EE),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "AM",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1D9E75),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Ahmed Mohamed",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "High School Student",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// Settings Card
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  /// Notifications Toggle
                  Obx(
                    () => SwitchListTile(
                      title: const Text("Notifications"),
                      value: controller.notificationsEnabled.value,
                      activeColor: const Color(0xFF1D9E75),
                      onChanged: (value) {
                        controller.notificationsEnabled.value = value;
                      },
                    ),
                  ),

                  const Divider(height: 1),

                  /// Reminder Time
                  Obx(
                    () => ListTile(
                      title: const Text("Reminder Time"),
                      subtitle: Text(controller.reminderTime.value),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () => controller.pickTime(context),
                    ),
                  ),

                  const Divider(height: 1),

                  /// Language
                  Obx(
                    () => ListTile(
                      title: const Text("Language"),
                      subtitle: Text(controller.language.value),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: controller.changeLanguage,
                    ),
                  ),

                  const Divider(height: 1),

                  /// Dark Mode Toggle
                  Obx(
                    () => SwitchListTile(
                      title: const Text("Dark Mode"),
                      value: controller.darkMode.value,
                      activeColor: const Color(0xFF1D9E75),
                      onChanged: (value) {
                        controller.toggleTheme(value);
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// Danger Zone
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: TextButton(
                onPressed: controller.clearAllData,
                child: const Text(
                  "Delete All Data",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
