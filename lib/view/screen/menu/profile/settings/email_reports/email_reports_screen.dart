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

          const SizedBox(height: 20),

          // Scrollable Cards Content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: const [
                  // Card 1: Daily Report Card
                  DailyReportCard(),

                  SizedBox(height: 16),

                  // Card 2: Weekly Report Card
                  WeeklyReportCard(),

                  SizedBox(height: 16),

                  // Card 3: Monthly Report Card
                  MonthlyReportCard(),

                  SizedBox(height: 16),

                  // Card 4: Task Summary Report Card
                  TaskSummaryReportCard(),

                  SizedBox(height: 16),

                  // Card 5: Point Someone Out Threshold Card
                  PointSomeoneOutCard(),

                  SizedBox(height: 16),

                  // Card 6: Who Receives Reports Cards
                  WhoReceivesReportsCard(),

                  SizedBox(height: 16),

                  // Card 7: Recent Reports Logs Card
                  RecentReportsCard(),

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
