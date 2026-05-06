import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_palnner_app/Controllers/navigation_controller.dart';
import 'package:study_palnner_app/Screens/home_page.dart';
import 'package:study_palnner_app/Screens/plan_list_screen.dart';
import 'package:study_palnner_app/Screens/progress_screen.dart';
import 'package:study_palnner_app/Screens/settings_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Get.find<NavigationController>();

    return Obx(
      () => Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        body: IndexedStack(
          index: nav.currentIndex.value,
          children: const [
            HomeScreen(),
            PlanListScreen(),
            ProgressScreen(),
            SettingsScreen(),
          ],
        ),
        floatingActionButton: nav.currentIndex.value == 0
            ? FloatingActionButton(
                backgroundColor: const Color(0xFF1D9E75),
                foregroundColor: Colors.white,
                elevation: 2,
                onPressed: () => Get.toNamed("/add"),
                child: const Icon(Icons.add),
              )
            : null,
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(color: Color(0xFFE8E6DF), width: 0.8),
            ),
          ),
          child: BottomNavigationBar(
            currentIndex: nav.currentIndex.value,
            onTap: nav.changePage,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: const Color(0xFF1D9E75),
            unselectedItemColor: const Color(0xFF888780),
            selectedFontSize: 11,
            unselectedFontSize: 11,
            elevation: 0,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.calendar_today_rounded),
                label: "My Plan",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bar_chart_rounded),
                label: "Progress",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings_rounded),
                label: "Settings",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
