// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/home/team_overview_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/home/team_overview_model.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/productivity_donut_chart_card.dart';
import 'widgets/team_overview_header.dart';
import 'widgets/team_performers_card.dart';
import 'widgets/team_today_activity_card.dart';

class TeamOverviewScreen extends StatelessWidget {
  const TeamOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TeamOverviewController controller =
        Get.isRegistered<TeamOverviewController>()
            ? Get.find<TeamOverviewController>()
            : Get.put(TeamOverviewController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const TeamOverviewHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildOverviewContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildOverviewContent(
    ThemeController themeController,
    TeamOverviewController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Welcome, Surbhi Soni', themeController, fontSize: 18),
                const SizedBox(height: 4),
                _buildMutedText('Admin · Thursday, December 17, 2026', themeController),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildMutedText('Trial ends', themeController),
                    _buildBoldText('Dec 30, 2027', themeController, fontSize: 14),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildMutedText('Upgrade plan', themeController),
                    const Text(
                      'Upgrade now',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColor.primaryButton,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Filter Dropdown Bar (All teams ▾ | Dec 17, 2026 ▾)
          _buildCard(
            themeController,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _buildBoldText('All teams', themeController, fontSize: 15),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_drop_down, size: 20),
                  ],
                ),
                Row(
                  children: [
                    _buildMutedText('Dec 17, 2026', themeController),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_drop_down, size: 20),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // 2x4 Metric Cards Grid
          Row(
            children: [
              Expanded(
                child: _buildGridMetricCard('Members', '24', 'Dec 2026', themeController),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildGridMetricCard('This month billing', '—', 'Dec 2026', themeController),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildGridMetricCard('Next billing date', 'Dec 30', 'See billing', themeController),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildGridMetricCard('Last invoice paid', '—', 'No payment shown', themeController),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildGridMetricCard('Today', '19h 32m', '16 members · 13 projects', themeController),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildGridMetricCard('Yesterday', '118h 01m', '18 members · 18 projects', themeController),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildGridMetricCard('This week', '404h 26m', '20 members · 27 projects', themeController),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildGridMetricCard('Last week', '640h 36m', '19 members · 29 projects', themeController),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Today's Activity Section
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Today\'s activity', themeController),
                const SizedBox(height: 4),
                _buildMutedText('16 active members', themeController),
                const SizedBox(height: 16),
                Obx(() {
                  final items = controller.filteredActivities;
                  return Column(
                    children: items.map<Widget>((item) {
                      return TeamTodayActivityCard(item: item);
                    }).toList(),
                  );
                }),
                const SizedBox(height: 8),
                const Divider(),
                const SizedBox(height: 8),
                _buildSummaryRow('Total logged', '19h 32m', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Billable', '16h 07m', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Amount', '₹1,415.93', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Productivity Circular Donut Chart Card
          const ProductivityDonutChartCard(),

          const SizedBox(height: 14),

          // Non-productive Apps Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Non-productive apps', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Today', themeController),
                const SizedBox(height: 14),
                _buildSummaryRow('Other apps', '0h 01m', themeController),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: const LinearProgressIndicator(
                    value: 1.0,
                    minHeight: 4,
                    backgroundColor: Color(0xFFE2E8F0),
                    valueColor: AlwaysStoppedAnimation<Color>(AppColor.errorRed),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Working Day & Time Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Working day & time', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Mon  Tue  Wed  Thu  Fri', themeController),
                const SizedBox(height: 14),
                _buildSummaryRow('Working hours', '10:00 – 18:30', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Late', '2', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Left early', '0', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Absent', '8', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Less tracking', '16', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Top Performers Card
          TeamPerformersCard(
            title: 'Top performers',
            dateSubtitle: 'Today',
            items: [
              PerformerModel(name: 'Harsh Patel', percentage: '85.34%', progress: 0.8534),
              PerformerModel(name: 'Mahesh Vadecha', percentage: '81.62%', progress: 0.8162),
              PerformerModel(name: 'Tushar Kachariya', percentage: '69.69%', progress: 0.6969),
              PerformerModel(name: 'Smit Khalasi', percentage: '68.15%', progress: 0.6815),
              PerformerModel(name: 'Pratham Desai', percentage: '66.06%', progress: 0.6606),
            ],
          ),

          const SizedBox(height: 14),

          // Least Performers Card
          TeamPerformersCard(
            title: 'Least performers',
            dateSubtitle: 'Today',
            items: [
              PerformerModel(name: 'Namrata Rathod', percentage: '0.00%', progress: 0.0, isLeast: true),
              PerformerModel(name: 'VedPrakash Pandey', percentage: '0.00%', progress: 0.0, isLeast: true),
              PerformerModel(name: 'Shubham Hingne', percentage: '0.00%', progress: 0.0, isLeast: true),
              PerformerModel(name: 'Pooja Jariwala', percentage: '14.18%', progress: 0.1418, isLeast: true),
            ],
          ),

          const SizedBox(height: 14),

          // Ongoing Projects & Tasks Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Ongoing projects & tasks', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Projects  /  Tasks   ·   Today', themeController),
                const SizedBox(height: 10),
                _buildSummaryRow('Total / Active', '57 / 57', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Open / On hold', '0 / 0', themeController),
                const SizedBox(height: 14),
                _buildProjectProgressBar('TrueYou', '1h 23m', 0.80, themeController),
                const SizedBox(height: 10),
                _buildProjectProgressBar('Kwinashi', '1h 21m', 0.78, themeController),
                const SizedBox(height: 10),
                _buildProjectProgressBar('USST', '1h 21m', 0.78, themeController),
                const SizedBox(height: 10),
                _buildProjectProgressBar('Sales & Marketing', '1h 15m', 0.72, themeController),
                const SizedBox(height: 10),
                _buildProjectProgressBar('HRMS', '1h 14m', 0.71, themeController),
                const SizedBox(height: 10),
                _buildProjectProgressBar('Kavera', '1h 13m', 0.70, themeController),
                const SizedBox(height: 10),
                _buildProjectProgressBar('Onebeat', '1h 13m', 0.70, themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Leave Requests Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Leave requests', themeController),
                const SizedBox(height: 4),
                _buildMutedText('5 pending', themeController),
                const SizedBox(height: 14),
                _buildLeaveRequestItem('Bhomil Rathod', 'Dec 16', themeController),
                const SizedBox(height: 12),
                _buildLeaveRequestItem('Bhomil Rathod', 'Dec 15', themeController),
                const SizedBox(height: 12),
                _buildLeaveRequestItem('Fiyusha Jain', 'Dec 31 – Jan 5', themeController),
                const SizedBox(height: 12),
                _buildLeaveRequestItem('Mahesh Vadecha', 'Dec 18', themeController),
                const SizedBox(height: 12),
                _buildLeaveRequestItem('Pooja Jariwala', 'Dec 16', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Comparison Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Comparison', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Today vs yesterday', themeController),
                const SizedBox(height: 14),
                _buildSummaryRow('Active members', '16 / 18', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Active projects', '13 / 17', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Billable hours', '16h 07m / 100h 23m', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Amount', '₹1,415.93 / ₹7,527.52', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Time Spent Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Time spent', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Tasks / Apps', themeController),
                const SizedBox(height: 14),
                _buildSummaryRow('Review Google ads', '1h 14m', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Jewellery validation', '1h 13m', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Onebeat flow', '1h 12m', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Deadlines Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Deadlines', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Missed 733 · Approaching 27', themeController),
                const SizedBox(height: 14),
                _buildSummaryRow('Sales and Marketing', 'Jan 31, 2027', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Veer Diamond', 'Oct 2, 2026', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Resolving VAPT issue', 'Oct 2, 2026', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Tasks Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Tasks', themeController),
                const SizedBox(height: 4),
                _buildMutedText('All dates', themeController),
                const SizedBox(height: 10),
                _buildBoldText('778 tasks in total', themeController, fontSize: 18),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: const LinearProgressIndicator(
                    value: 0.85,
                    minHeight: 5,
                    backgroundColor: Color(0xFFE2E8F0),
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF10B981)),
                  ),
                ),
                const SizedBox(height: 14),
                _buildSummaryRow('Completed', '662', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Active', '0', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Open', '30', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Recent Screenshots Card with Fixed Height & Scrollable Container
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Recent screenshots', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Today · 11:20 AM', themeController),
                const SizedBox(height: 14),
                SizedBox(
                  height: 380,
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        _buildScreenshotPreviewItem('Namrata Rathod', 'HRMS', themeController),
                        const SizedBox(height: 16),
                        _buildScreenshotPreviewItem('Het Lodariya', 'TrueYou', themeController),
                        const SizedBox(height: 16),
                        _buildScreenshotPreviewItem('Tushar Kachariya', 'Kavera', themeController),
                        const SizedBox(height: 16),
                        _buildScreenshotPreviewItem('Nilesh Paradva', 'Kwinashi', themeController),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Support Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Support', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Available 24/7', themeController),
                const SizedBox(height: 12),
                _buildSummaryRow('Open a ticket', 'Contact', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Admin / Employee', '4 / 20', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Desktop App Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Desktop app', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Latest version 3.0.4', themeController),
                const SizedBox(height: 12),
                _buildDownloadRow('Windows', controller, themeController),
                const SizedBox(height: 8),
                _buildDownloadRow('macOS (Intel)', controller, themeController),
                const SizedBox(height: 8),
                _buildDownloadRow('macOS (Apple silicon)', controller, themeController),
              ],
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildCard(ThemeController themeController, {required Widget child}) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.2)
                  : Colors.black.withValues(alpha: 0.02),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: child,
      );
    });
  }

  Widget _buildGridMetricCard(String label, String value, String subtext, ThemeController themeController) {
    return _buildCard(
      themeController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMutedText(label, themeController),
          const SizedBox(height: 6),
          _buildBoldText(value, themeController, fontSize: 20),
          const SizedBox(height: 6),
          _buildMutedText(subtext, themeController),
        ],
      ),
    );
  }

  Widget _buildProjectProgressBar(String name, String timeText, double value, ThemeController themeController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildMutedText(name, themeController),
            _buildBoldText(timeText, themeController, fontSize: 13),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 5,
            backgroundColor: const Color(0xFFE2E8F0),
            valueColor: const AlwaysStoppedAnimation<Color>(AppColor.primaryButton),
          ),
        ),
      ],
    );
  }

  Widget _buildLeaveRequestItem(String name, String date, ThemeController themeController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildBoldText(name, themeController, fontSize: 14),
            _buildMutedText(date, themeController),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  backgroundColor: const Color(0xFFF1F5F9),
                ),
                child: const Text(
                  'Approve',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF047857)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  backgroundColor: const Color(0xFFF1F5F9),
                ),
                child: const Text(
                  'Reject',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColor.errorRed),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildScreenshotPreviewItem(String member, String project, ThemeController themeController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: themeController.isDarkMode.value
                  ? const Color(0xFF334155)
                  : const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              'Screenshot preview',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColor.getSubtitleTextColor(themeController.isDarkMode.value),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildMutedText(member, themeController),
            _buildBoldText(project, themeController, fontSize: 13),
          ],
        ),
      ],
    );
  }

  Widget _buildBoldText(String text, ThemeController themeController, {double fontSize = 17}) {
    return Obx(
      () => Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          color: AppColor.getTitleTextColor(themeController.isDarkMode.value),
        ),
      ),
    );
  }

  Widget _buildMutedText(String text, ThemeController themeController) {
    return Obx(
      () => Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: AppColor.getSubtitleTextColor(themeController.isDarkMode.value),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, ThemeController themeController) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: _buildMutedText(label, themeController)),
        _buildBoldText(value, themeController, fontSize: 14),
      ],
    );
  }

  Widget _buildDownloadRow(String label, TeamOverviewController controller, ThemeController themeController) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildMutedText(label, themeController),
        GestureDetector(
          onTap: controller.onDownloadApp,
          child: const Text(
            'Download',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColor.primaryButton,
            ),
          ),
        ),
      ],
    );
  }
}
