// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/email_reports/email_reports_controller.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/daily_report_card.dart';
import 'widgets/email_reports_header.dart';
import 'widgets/monthly_report_card.dart';
import 'widgets/point_someone_out_card.dart';
import 'widgets/recent_reports_card.dart';
import 'widgets/task_summary_report_card.dart';
import 'widgets/weekly_report_card.dart';
import 'widgets/who_receives_reports_card.dart';

class EmailReportsScreen extends StatelessWidget {
  const EmailReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.isRegistered<EmailReportsController>()
        ? Get.find<EmailReportsController>()
        : Get.put(EmailReportsController());

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const EmailReportsHeader(),

          SizedBox(height: Get.height * 0.022),

          // Scrollable Cards Content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // Card 1: Daily Report Card
                  const DailyReportCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Card 2: Weekly Report Card
                  const WeeklyReportCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Card 3: Monthly Report Card
                  const MonthlyReportCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Card 4: Task Summary Report Card
                  const TaskSummaryReportCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Card 5: Point Someone Out Threshold Card
                  const PointSomeoneOutCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Card 6: Who Receives Reports Cards
                  const WhoReceivesReportsCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Card 7: Recent Reports Logs Card
                  const RecentReportsCard(),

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
