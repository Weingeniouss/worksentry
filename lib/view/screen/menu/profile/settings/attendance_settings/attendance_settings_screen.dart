// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/attendance_settings/attendance_settings_controller.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/absences_sandwich_card.dart';
import 'widgets/attendance_settings_header.dart';
import 'widgets/overtime_settings_card.dart';
import 'widgets/schedule_settings_card.dart';
import 'widgets/work_on_days_off_card.dart';

class AttendanceSettingsScreen extends StatelessWidget {
  const AttendanceSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.isRegistered<AttendanceSettingsController>()
        ? Get.find<AttendanceSettingsController>()
        : Get.put(AttendanceSettingsController());

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const AttendanceSettingsHeader(),

          SizedBox(height: Get.height * 0.022),

          // Scrollable Settings Cards Content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // Card 1: Schedule Settings Card
                  const ScheduleSettingsCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Card 2: Overtime Settings Card
                  const OvertimeSettingsCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Card 3: Sandwich Rule (Absences) Card
                  const AbsencesSandwichCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Card 4: Work on Days Off Card
                  const WorkOnDaysOffCard(),

                  SizedBox(height: Get.height * 0.022),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
