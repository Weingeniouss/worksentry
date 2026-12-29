// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/attendance/attendance_controller.dart';
import 'package:worksentry/view/utils/widgets/common_padding.dart';

import 'widgets/attendance_header.dart';
import 'widgets/attendance_metrics_grid.dart';
import 'widgets/attendance_navigation_links.dart';
import 'widgets/attendance_segment_toggle.dart';
import 'widgets/member_attendance_card.dart';
import 'widgets/search_and_filter_bar.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AttendanceController controller =
        Get.isRegistered<AttendanceController>()
            ? Get.find<AttendanceController>()
            : Get.put(AttendanceController());

    return CommonPadding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top App Bar Header
            const AttendanceHeader(),

            SizedBox(height: Get.height * 0.022),

            attendanceScreenData(controller),
          ],
        ),
      ),
    );
  }
}

Widget attendanceScreenData(AttendanceController controller) {
  return Column(
    children: [
      // Daily / Custom Segment Toggle
      const AttendanceSegmentToggle(),

      SizedBox(height: Get.height * 0.02),

      // Metrics Summary Grid (Present, Absent, Late, Left early)
      const AttendanceMetricsGrid(),

      SizedBox(height: Get.height * 0.022),

      // On Time Status & Search Filter Bar
      const SearchAndFilterBar(),

      SizedBox(height: Get.height * 0.02),

      // Attendance Member Cards List
      Obx(() {
        final members = controller.filteredMembers;
        return Column(
          children: members.map<Widget>((member) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 14.0),
              child: MemberAttendanceCard(
                member: member,
                onTap: () {
                  // Action on card click
                },
              ),
            );
          }).toList(),
        );
      }),

      SizedBox(height: Get.height * 0.012),

      // Pagination Text, Primary Summary Button, and Option Links
      const AttendanceNavigationLinks(),

      SizedBox(height: Get.height * 0.018),
    ],
  );
}
