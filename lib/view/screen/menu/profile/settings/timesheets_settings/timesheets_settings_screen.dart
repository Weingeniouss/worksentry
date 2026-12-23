// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/timesheets_settings/timesheets_settings_controller.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/timesheets_reminders_card.dart';
import 'widgets/timesheets_rules_card.dart';
import 'widgets/timesheets_settings_header.dart';
import 'widgets/weekly_approval_card.dart';
import 'widgets/workload_limits_card.dart';

class TimesheetsSettingsScreen extends StatelessWidget {
  const TimesheetsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.isRegistered<TimesheetsSettingsController>()
        ? Get.find<TimesheetsSettingsController>()
        : Get.put(TimesheetsSettingsController());

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const TimesheetsSettingsHeader(),

          const SizedBox(height: 20),

          // Scrollable Settings Cards
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: const [
                  // Card 1: Weekly Approval Card
                  WeeklyApprovalCard(),

                  SizedBox(height: 16),

                  // Card 2: Timesheets Rules Card
                  TimesheetsRulesCard(),

                  SizedBox(height: 16),

                  // Card 3: Timesheets Reminders Card
                  TimesheetsRemindersCard(),

                  SizedBox(height: 16),

                  // Card 4: Workload Limits Card
                  WorkloadLimitsCard(),

                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
