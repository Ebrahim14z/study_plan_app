// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:study_palnner_app/Screens/add_subject_screen.dart';
// import 'package:study_palnner_app/Screens/home_page.dart';
// import 'package:study_palnner_app/Screens/plan_screen.dart';
// import 'package:study_palnner_app/Screens/progress_screen.dart';
// import 'package:study_palnner_app/Screens/settings_screen.dart';
// import 'package:study_palnner_app/Screens/splash.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: "Study Planner",
//       initialRoute: "/",
//       getPages: [
//         GetPage(name: "/", page: () => const HomeScreen()),
//         GetPage(name: "/home", page: () => const HomeScreen()),
//         GetPage(name: "/add", page: () => const AddSubjectScreen()),
//         GetPage(name: "/plan", page: () => const PlanScreen()),
//         GetPage(name: "/progress", page: () => const ProgressScreen()),
//         GetPage(name: "/settings", page: () => const SettingsScreen()),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:study_palnner_app/Controllers/home_controller.dart';
// import 'package:study_palnner_app/Controllers/navigation_controller.dart';
// import 'package:study_palnner_app/Screens/add_subject_screen.dart';
// import 'package:study_palnner_app/Screens/main_screen.dart';
// import 'package:study_palnner_app/Screens/plan_list_screen.dart';
// import 'package:study_palnner_app/Screens/plan_screen.dart';
// import 'package:study_palnner_app/Screens/splash.dart';

// void main() {
//   Get.put(HomeController());
//   Get.put(NavigationController());
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'Study Planner',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         fontFamily: 'SF Pro Display',
//         scaffoldBackgroundColor: const Color(0xFFF8F9FA),
//       ),
//       initialRoute: "/",
//       getPages: [
//         GetPage(name: "/", page: () => const SplashScreen()),
//         GetPage(name: "/main", page: () => const MainScreen()),

//         GetPage(name: "/add", page: () => const AddSubjectScreen()),
//         GetPage(name: "/plan", page: () => const PlanListScreen()),
//         GetPage(name: "/plan_screen", page: () => const PlanScreen()),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart'; // ← ضيف ده
// import 'package:study_palnner_app/Controllers/home_controller.dart';
// import 'package:study_palnner_app/Controllers/navigation_controller.dart';
// import 'package:study_palnner_app/Screens/add_subject_screen.dart';
// import 'package:study_palnner_app/Screens/main_screen.dart';
// import 'package:study_palnner_app/Screens/plan_list_screen.dart';
// import 'package:study_palnner_app/Screens/plan_screen.dart';
// import 'package:study_palnner_app/Screens/splash.dart';

// void main() async {
//   await GetStorage.init(); // ← لازم قبل runApp
//   Get.put(HomeController());
//   Get.put(NavigationController());
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'Study Planner',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         fontFamily: 'SF Pro Display',
//         scaffoldBackgroundColor: const Color(0xFFF8F9FA),
//       ),
//       initialRoute: "/",
//       getPages: [
//         GetPage(name: "/", page: () => const SplashScreen()),
//         GetPage(name: "/main", page: () => const MainScreen()),
//         GetPage(name: "/add", page: () => const AddSubjectScreen()),
//         GetPage(name: "/plan", page: () => const PlanScreen()),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:study_palnner_app/Controllers/home_controller.dart';
import 'package:study_palnner_app/Controllers/navigation_controller.dart';
import 'package:study_palnner_app/Screens/add_subject_screen.dart';
import 'package:study_palnner_app/Screens/main_screen.dart';
import 'package:study_palnner_app/Screens/plan_screen.dart';
import 'package:study_palnner_app/Screens/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  Get.put(HomeController());
  Get.put(NavigationController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Study Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'SF Pro Display',
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
      ),
      initialRoute: "/",
      getPages: [
        GetPage(name: "/", page: () => const SplashScreen()),
        GetPage(name: "/main", page: () => const MainScreen()),
        GetPage(name: "/add", page: () => const AddSubjectScreen()),
        GetPage(name: "/plan", page: () => const PlanScreen()),
      ],
    );
  }
}
