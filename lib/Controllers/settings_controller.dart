import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  var notificationsEnabled = true.obs;
  var darkMode = false.obs;
  var language = "English".obs;
  var reminderTime = "8:00 AM".obs;

  void pickTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 8, minute: 0),
    );

    if (picked != null) {
      reminderTime.value = picked.format(context);
    }
  }

  void changeLanguage() {
    language.value = language.value == "English" ? "Arabic" : "English";
  }

  void toggleTheme(bool value) {
    darkMode.value = value;
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  void clearAllData() {
    Get.snackbar(
      "Warning",
      "All data has been deleted",
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
