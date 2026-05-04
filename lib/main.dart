import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_palnner_app/Screens/add_subject_screen.dart';
import 'package:study_palnner_app/Screens/home_page.dart';
import 'package:study_palnner_app/Screens/plan_screen.dart';
import 'package:study_palnner_app/Screens/progress_screen.dart';
import 'package:study_palnner_app/Screens/settings_screen.dart';
import 'package:study_palnner_app/Screens/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Study Planner",
      initialRoute: "/",
      getPages: [
        GetPage(name: "/", page: () => const SettingsScreen()),
        GetPage(name: "/home", page: () => const HomeScreen()),
        GetPage(name: "/add", page: () => const AddSubjectScreen()),
        GetPage(name: "/plan", page: () => const PlanScreen()),
        GetPage(name: "/progress", page: () => const ProgressScreen()),
        GetPage(name: "/settings", page: () => const SettingsScreen()),
      ],
    );
  }
}
