// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home_controller.dart';
import 'package:worksentry/view/screen/menu/attendance/attendance_screen.dart';
import 'package:worksentry/view/screen/menu/home/home_screen.dart';
import 'package:worksentry/view/screen/menu/profile/profile_screen.dart';
import 'package:worksentry/view/screen/menu/reports/reports_screen.dart';
import 'package:worksentry/view/screen/menu/tasks/tasks_screen.dart';
import 'package:worksentry/view/utils/bottom/bottom_nav_bar.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    return CommonScaffold(
      usePadding: false,
      bottomNavigationBar: const BottomNavBarPanel(),
      body: Obx(
        () => IndexedStack(
          index: controller.currentNavIndex.value,
          children: const [
            HomeScreen(),
            AttendanceScreen(),
            TasksScreen(),
            ReportsScreen(),
            ProfileScreen(),
          ],
        ),
      ),
    );
  }
}
