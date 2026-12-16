// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/home/team_overview_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/home/team_overview_model.dart';
import 'package:worksentry/view/screen/menu/home/leave/widgets/search_with_download_bar.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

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
          // Subtitle: Monday, December 7, 2026 · All teams
          Obx(
            () => Text(
              AppString.mondayDec7Sub,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(
                  themeController.isDarkMode.value,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Search Bar with Download Icon
          SearchWithDownloadBar(
            hintText: 'Search members or projects',
            searchController: controller.searchController,
            onFilterTap: controller.onFilterTap,
            onDownloadTap: () {},
          ),

          const SizedBox(height: 20),

          // All teams · December 7th, 2026 Card
          _buildCard(
            themeController,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  AppString.allTeamsHeader,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                Text(
                  AppString.dec7th2026Header,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Admin Greeting Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Admin', themeController),
                const SizedBox(height: 6),
                _buildMutedText('Welcome, Surbhi Soni', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Monday, December 7, 2026', themeController),
                const SizedBox(height: 4),
                _buildMutedText('12:41 PM', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Members Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMutedText('Members', themeController),
                const SizedBox(height: 4),
                _buildBoldText('23', themeController, fontSize: 18),
                const SizedBox(height: 6),
                _buildMutedText('Dec 2026', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Billing Cards (This month, Next billing, Last invoice)
          _buildSimpleStatCard('This month billing', '—', 'Dec 2026', themeController),
          const SizedBox(height: 14),
          _buildSimpleStatCard('Next billing date', 'Dec 30, 2027', null, themeController),
          const SizedBox(height: 14),
          _buildSimpleStatCard('Last invoice paid', '—', null, themeController),

          const SizedBox(height: 14),

          // Today Comparison Card
          _buildTimeComparisonCard(
            title: 'Today',
            changeText: '↑ 100.00%',
            timeText: '22h 13m',
            subTimeText: 'Yesterday: 0h 00m',
            activeMembers: '17',
            activeProjects: '18',
            themeController: themeController,
          ),

          const SizedBox(height: 14),

          // Yesterday Comparison Card
          _buildTimeComparisonCard(
            title: 'Yesterday',
            changeText: '↓ 100.00%',
            timeText: '0h 00m',
            subTimeText: 'Day before: 0h 57m',
            activeMembers: '0',
            activeProjects: '0',
            themeController: themeController,
          ),

          const SizedBox(height: 14),

          // This week Comparison Card
          _buildTimeComparisonCard(
            title: 'This week',
            changeText: '↓ 96.30%',
            timeText: '22h 13m',
            subTimeText: 'Last week: 599h 50m',
            themeController: themeController,
          ),

          const SizedBox(height: 14),

          // Last week Comparison Card
          _buildTimeComparisonCard(
            title: 'Last week',
            changeText: '↓ 12.25%',
            timeText: '599h 50m',
            subTimeText: 'Week before: 683h 36m',
            activeMembers: '19',
            activeProjects: '28',
            themeController: themeController,
          ),

          const SizedBox(height: 20),

          // Today's Activity Section Header
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Today\'s activity', themeController),
                const SizedBox(height: 4),
                _buildMutedText('17 active members', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Today's Activity Member Cards List
          Obx(() {
            final items = controller.filteredActivities;
            return Column(
              children: items.map<Widget>((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: TeamTodayActivityCard(item: item),
                );
              }).toList(),
            );
          }),

          const SizedBox(height: 14),

          // Totals Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('TOTALS', themeController, fontSize: 16),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(child: _buildGridItem('In time', 'Total', themeController)),
                    Expanded(child: _buildGridItem('Logged', '22h 13m', themeController)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _buildGridItem('Billable', '18h 29m', themeController)),
                    Expanded(child: _buildGridItem('Amount', '₹251.67', themeController)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _buildGridItem('Productive', '38%', themeController)),
                    Expanded(child: _buildGridItem('Non-productive', '0%', themeController)),
                  ],
                ),
                const SizedBox(height: 12),
                _buildGridItem('Inactive', '9%', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Productivity Overview Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMutedText('Productivity', themeController),
                const SizedBox(height: 4),
                _buildBoldText('Today', themeController),
                const SizedBox(height: 6),
                _buildMutedText('39% more productive than yesterday', themeController),
                const SizedBox(height: 12),
                _buildSummaryRow('Productive', '39%', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Non-productive', '0%', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Neutral', '19%', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Inactive', '10%', themeController),
              ],
            ),
          ),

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
                const SizedBox(height: 8),
                _buildMutedText('No non-productive apps', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Nothing non-productive was used on this day.', themeController),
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
                _buildMutedText('Mon Tue Wed Thu Fri', themeController),
                const SizedBox(height: 12),
                _buildSummaryRow('Working hours', '10:00 – 18:30', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Late', '3', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Early leaving', '17', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Absent', '6', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Less tracking', '17', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Top Performers Card
          TeamPerformersCard(
            title: 'Top performers',
            dateSubtitle: 'Today',
            items: [
              PerformerModel(name: 'Kuldeep Singh', percentage: '87.79%'),
              PerformerModel(name: 'Mahesh Vadecha', percentage: '76.02%'),
              PerformerModel(name: 'Tushar Kachariya', percentage: '67.05%'),
              PerformerModel(name: 'Harsh Vyas', percentage: '57.33%'),
              PerformerModel(name: 'Nilesh Paradva', percentage: '56.80%'),
              PerformerModel(name: 'Smit Khalasi', percentage: '56.71%'),
            ],
          ),

          const SizedBox(height: 14),

          // Least Performers Card
          TeamPerformersCard(
            title: 'Least performers',
            dateSubtitle: 'Today',
            items: [
              PerformerModel(name: 'Shubham Hingne', percentage: '0.00%'),
              PerformerModel(name: 'VedPrakash Pandey', percentage: '0.00%'),
              PerformerModel(name: 'Namrata Rathod', percentage: '0.00%'),
              PerformerModel(name: 'Fiyusha Jain', percentage: '7.87%'),
              PerformerModel(name: 'Het Lodariya', percentage: '13.72%'),
              PerformerModel(name: 'Pooja Jariwala', percentage: '19.14%'),
              PerformerModel(name: 'Arpit Radadiya', percentage: '29.08%'),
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
                _buildMutedText('Projects · Today', themeController),
                const SizedBox(height: 8),
                _buildMutedText('Total 56 · Open 0', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Active 56 · On hold 0', themeController),
                const SizedBox(height: 12),
                _buildSummaryRow('USST · 12%', '3h 00m', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('TrueYou · 11%', '2h 39m', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('CKNYC · 10%', '2h 25m', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Weingenious · 6%', '1h 37m', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Ashth · 6%', '1h 32m', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Azzure · 6%', '1h 31m', themeController),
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
                _buildMutedText('0 pending', themeController),
                const SizedBox(height: 8),
                _buildMutedText('No pending requests', themeController),
                const SizedBox(height: 4),
                _buildMutedText('New leave requests show here.', themeController),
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
                const SizedBox(height: 12),
                _buildSummaryRow('Active members · 17 / 0', '↑ 100%', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Active projects · 18 / 0', '↑ 100%', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Billable hours · 20h 30m / 0h', '↑ 100%', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow('Amount · ₹276.83 / ₹0.00', '↑ 100%', themeController),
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
                const SizedBox(height: 8),
                _buildMutedText('We are available 24/7 to solve issues and answer your questions.', themeController),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: controller.onOpenTicket,
                  child: const Text(
                    'Open a ticket',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColor.primaryButton,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _buildMutedText('Admin 4 Employee 19', themeController),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Desktop App Download Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText('Desktop app', themeController),
                const SizedBox(height: 4),
                _buildMutedText('Members track time with the desktop app.', themeController),
                const SizedBox(height: 12),
                _buildDownloadRow('Windows', controller, themeController),
                const SizedBox(height: 10),
                _buildDownloadRow('macOS (Intel)', controller, themeController),
                const SizedBox(height: 10),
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

  Widget _buildSimpleStatCard(String label, String value, String? date, ThemeController themeController) {
    return _buildCard(
      themeController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBoldText(label, themeController),
          const SizedBox(height: 6),
          _buildMutedText(value, themeController),
          if (date != null) ...[
            const SizedBox(height: 4),
            _buildMutedText(date, themeController),
          ],
        ],
      ),
    );
  }

  Widget _buildTimeComparisonCard({
    required String title,
    required String changeText,
    required String timeText,
    required String subTimeText,
    String? activeMembers,
    String? activeProjects,
    required ThemeController themeController,
  }) {
    return _buildCard(
      themeController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildBoldText(title, themeController),
              Text(
                changeText,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: changeText.startsWith('↑')
                      ? const Color(0xFF10B981)
                      : AppColor.getTitleTextColor(themeController.isDarkMode.value),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          _buildMutedText(timeText, themeController),
          const SizedBox(height: 4),
          _buildMutedText(subTimeText, themeController),
          if (activeMembers != null && activeProjects != null) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _buildGridItem('Active members', activeMembers, themeController)),
                Expanded(child: _buildGridItem('Active projects', activeProjects, themeController)),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildGridItem(String label, String value, ThemeController themeController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildMutedText(label, themeController),
        const SizedBox(height: 4),
        _buildBoldText(value, themeController, fontSize: 15),
      ],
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
