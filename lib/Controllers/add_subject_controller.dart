import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddSubjectController extends GetxController {
  final nameController = TextEditingController();

  var selectedDate = Rxn<DateTime>();
  var hoursPerDay = 2.0.obs;
  var difficulty = "Medium".obs;

  void pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      selectedDate.value = picked;
    }
  }

  void calculatePlan() {
    if (nameController.text.isEmpty || selectedDate.value == null) {
      Get.snackbar(
        "Missing Data",
        "Please fill all required fields",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    Get.snackbar(
      "Plan Created",
      "Your study plan was generated successfully!",
      snackPosition: SnackPosition.BOTTOM,
    );

    Get.back();
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}
