// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/home/team_overview_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/home/team_overview_model.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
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
                _buildBoldText(
                  AppString.welcomeUserSub,
                  themeController,
                  fontSize: 18,
                ),
                const SizedBox(height: 4),
                _buildMutedText(AppString.adminDateSub, themeController),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildMutedText(AppString.trialEndsLabel, themeController),
                    _buildBoldText(
                      AppString.trialEndsVal,
                      themeController,
                      fontSize: 14,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildMutedText(
                      AppString.upgradePlanLabel,
                      themeController,
                    ),
                    const Text(
                      AppString.upgradeNow,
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

          // Filter Dropdown Bar
          _buildCard(
            themeController,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _buildBoldText(
                      AppString.allTeamsDropdown,
                      themeController,
                      fontSize: 15,
                    ),
                    const SizedBox(width: 4),
                    const Icon(AppIcon.arrowDropDown, size: 20),
                  ],
                ),
                Row(
                  children: [
                    _buildMutedText(
                      AppString.dec17DateDropdown,
                      themeController,
                    ),
                    const SizedBox(width: 4),
                    const Icon(AppIcon.arrowDropDown, size: 20),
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
                child: _buildGridMetricCard(
                  AppString.membersLabelHeader,
                  '24',
                  AppString.dec2026Month,
                  themeController,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildGridMetricCard(
                  AppString.thisMonthBilling,
                  '—',
                  AppString.dec2026Month,
                  themeController,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildGridMetricCard(
                  AppString.nextBillingDateLabel,
                  AppString.nextBillingDateValue,
                  AppString.seeBillingLink,
                  themeController,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildGridMetricCard(
                  AppString.lastInvoicePaid,
                  '—',
                  AppString.noPaymentShownText,
                  themeController,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildGridMetricCard(
                  AppString.todayHeader,
                  '19h 32m',
                  AppString.todayLogSub,
                  themeController,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildGridMetricCard(
                  AppString.yesterdayHeader,
                  '118h 01m',
                  AppString.yesterdayLogSub,
                  themeController,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildGridMetricCard(
                  AppString.thisWeekHeader,
                  '404h 26m',
                  AppString.thisWeekLogSub,
                  themeController,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildGridMetricCard(
                  AppString.lastWeekHeader,
                  '640h 36m',
                  AppString.lastWeekLogSub,
                  themeController,
                ),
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
                _buildBoldText(AppString.todaysActivityHeader, themeController),
                const SizedBox(height: 4),
                _buildMutedText(
                  AppString.activeMembersCountSub,
                  themeController,
                ),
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
                _buildSummaryRow(
                  AppString.totalLoggedLabel,
                  '19h 32m',
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(
                  AppString.billableHoursLabel,
                  '16h 07m',
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(
                  AppString.amountLabelText,
                  '₹1,415.93',
                  themeController,
                ),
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
                _buildBoldText(
                  AppString.teamOverviewNonProductiveAppsHeader,
                  themeController,
                ),
                const SizedBox(height: 4),
                _buildMutedText(AppString.todayHeader, themeController),
                const SizedBox(height: 14),
                _buildSummaryRow(
                  AppString.otherAppsLabel,
                  '0h 01m',
                  themeController,
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: 1.0,
                    minHeight: 4,
                    backgroundColor: AppColor.getSlatePreviewColor(
                      themeController.isDarkMode.value,
                    ),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColor.errorRed,
                    ),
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
                _buildBoldText(
                  AppString.workingDayAndTimeHeader,
                  themeController,
                ),
                const SizedBox(height: 4),
                _buildMutedText(AppString.workingDaysWeekList, themeController),
                const SizedBox(height: 14),
                _buildSummaryRow(
                  AppString.workingHoursHeader,
                  AppString.workingHoursValue,
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(AppString.lateLabel, '2', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow(
                  AppString.leftEarlyLabel,
                  '0',
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(AppString.absentLabel, '8', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow(
                  AppString.lessTrackingLabel,
                  '16',
                  themeController,
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Top Performers Card
          TeamPerformersCard(
            title: AppString.topPerformersHeader,
            dateSubtitle: AppString.todayHeader,
            items: [
              PerformerModel(
                name: 'Harsh Patel',
                percentage: '85.34%',
                progress: 0.8534,
              ),
              PerformerModel(
                name: 'Mahesh Vadecha',
                percentage: '81.62%',
                progress: 0.8162,
              ),
              PerformerModel(
                name: 'Tushar Kachariya',
                percentage: '69.69%',
                progress: 0.6969,
              ),
              PerformerModel(
                name: 'Smit Khalasi',
                percentage: '68.15%',
                progress: 0.6815,
              ),
              PerformerModel(
                name: 'Pratham Desai',
                percentage: '66.06%',
                progress: 0.6606,
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Least Performers Card
          TeamPerformersCard(
            title: AppString.leastPerformersHeader,
            dateSubtitle: AppString.todayHeader,
            items: [
              PerformerModel(
                name: 'Namrata Rathod',
                percentage: '0.00%',
                progress: 0.0,
                isLeast: true,
              ),
              PerformerModel(
                name: 'VedPrakash Pandey',
                percentage: '0.00%',
                progress: 0.0,
                isLeast: true,
              ),
              PerformerModel(
                name: 'Shubham Hingne',
                percentage: '0.00%',
                progress: 0.0,
                isLeast: true,
              ),
              PerformerModel(
                name: 'Pooja Jariwala',
                percentage: '14.18%',
                progress: 0.1418,
                isLeast: true,
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Ongoing Projects & Tasks Card
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText(
                  AppString.ongoingProjectsTasksHeader,
                  themeController,
                ),
                const SizedBox(height: 4),
                _buildMutedText(
                  AppString.projectsTasksTodaySub,
                  themeController,
                ),
                const SizedBox(height: 10),
                _buildSummaryRow(
                  AppString.totalActiveLabel,
                  AppString.totalActiveVal,
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(
                  AppString.openOnHoldLabel,
                  AppString.openOnHoldVal,
                  themeController,
                ),
                const SizedBox(height: 14),
                _buildProjectProgressBar(
                  'TrueYou',
                  '1h 23m',
                  0.80,
                  themeController,
                ),
                const SizedBox(height: 10),
                _buildProjectProgressBar(
                  'Kwinashi',
                  '1h 21m',
                  0.78,
                  themeController,
                ),
                const SizedBox(height: 10),
                _buildProjectProgressBar(
                  'USST',
                  '1h 21m',
                  0.78,
                  themeController,
                ),
                const SizedBox(height: 10),
                _buildProjectProgressBar(
                  'Sales & Marketing',
                  '1h 15m',
                  0.72,
                  themeController,
                ),
                const SizedBox(height: 10),
                _buildProjectProgressBar(
                  'HRMS',
                  '1h 14m',
                  0.71,
                  themeController,
                ),
                const SizedBox(height: 10),
                _buildProjectProgressBar(
                  'Kavera',
                  '1h 13m',
                  0.70,
                  themeController,
                ),
                const SizedBox(height: 10),
                _buildProjectProgressBar(
                  'Onebeat',
                  '1h 13m',
                  0.70,
                  themeController,
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Leave Requests Card (ONLY LEAVE SECTION ENHANCED TO SHOW WHY APPLIED)
          _buildCard(
            themeController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBoldText(AppString.leaveRequestsHeader, themeController),
                const SizedBox(height: 4),
                _buildMutedText(AppString.fivePendingSub, themeController),
                const SizedBox(height: 14),

                _buildLeaveRequestItem(
                  name: 'Bhomil Rathod',
                  date: 'Dec 16, 2026',
                  leaveType: 'Casual Leave',
                  duration: 'Full day',
                  reasonToApply: 'Family function & personal work at home.',
                  onApprove: () => controller.onApproveLeave('Bhomil Rathod'),
                  onReject: () => controller.onRejectLeave('Bhomil Rathod'),
                  themeController: themeController,
                ),

                _buildItemDivider(themeController),

                _buildLeaveRequestItem(
                  name: 'Namrata Rathod',
                  date: 'Dec 15, 2026',
                  leaveType: 'Sick Leave',
                  duration: 'Full day',
                  reasonToApply: 'High fever and doctor recommendation.',
                  onApprove: () => controller.onApproveLeave('Namrata Rathod'),
                  onReject: () => controller.onRejectLeave('Namrata Rathod'),
                  themeController: themeController,
                ),

                _buildItemDivider(themeController),

                _buildLeaveRequestItem(
                  name: 'Fiyusha Jain',
                  date: 'Dec 31 – Jan 5, 2027',
                  leaveType: 'Annual Leave',
                  duration: '6 days',
                  reasonToApply: 'New Year family trip out of station.',
                  onApprove: () => controller.onApproveLeave('Fiyusha Jain'),
                  onReject: () => controller.onRejectLeave('Fiyusha Jain'),
                  themeController: themeController,
                ),

                _buildItemDivider(themeController),

                _buildLeaveRequestItem(
                  name: 'Mahesh Vadecha',
                  date: 'Dec 18, 2026',
                  leaveType: 'Casual Leave',
                  duration: '2nd half',
                  reasonToApply: 'Personal vehicle service & insurance work.',
                  onApprove: () => controller.onApproveLeave('Mahesh Vadecha'),
                  onReject: () => controller.onRejectLeave('Mahesh Vadecha'),
                  themeController: themeController,
                ),

                _buildItemDivider(themeController),

                _buildLeaveRequestItem(
                  name: 'Pooja Jariwala',
                  date: 'Dec 16, 2026',
                  leaveType: 'Other',
                  duration: 'Full day',
                  reasonToApply: 'Attending sibling graduation ceremony.',
                  onApprove: () => controller.onApproveLeave('Pooja Jariwala'),
                  onReject: () => controller.onRejectLeave('Pooja Jariwala'),
                  themeController: themeController,
                ),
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
                _buildBoldText(AppString.comparisonHeader, themeController),
                const SizedBox(height: 4),
                _buildMutedText(AppString.todayVsYesterdaySub, themeController),
                const SizedBox(height: 14),
                _buildSummaryRow(
                  AppString.activeMembersLabel,
                  '16 / 18',
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(
                  AppString.activeProjectsLabel,
                  '13 / 17',
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(
                  AppString.billableHoursLabel,
                  '16h 07m / 100h 23m',
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(
                  AppString.amountLabelText,
                  '₹1,415.93 / ₹7,527.52',
                  themeController,
                ),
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
                _buildBoldText(AppString.timeSpentHeader, themeController),
                const SizedBox(height: 4),
                _buildMutedText(AppString.tasksAppsSub, themeController),
                const SizedBox(height: 14),
                _buildSummaryRow(
                  'Review Google ads',
                  '1h 14m',
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(
                  'Jewellery validation',
                  '1h 13m',
                  themeController,
                ),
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
                _buildBoldText(AppString.deadlinesHeader, themeController),
                const SizedBox(height: 4),
                _buildMutedText(AppString.deadlinesSubText, themeController),
                const SizedBox(height: 14),
                _buildSummaryRow(
                  'Sales and Marketing',
                  'Jan 31, 2027',
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(
                  'Veer Diamond',
                  'Oct 2, 2026',
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(
                  'Resolving VAPT issue',
                  'Oct 2, 2026',
                  themeController,
                ),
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
                _buildBoldText(AppString.tasksTitle, themeController),
                const SizedBox(height: 4),
                _buildMutedText(AppString.allTeamsDropdown, themeController),
                const SizedBox(height: 10),
                _buildBoldText(
                  AppString.tasksInTotalVal,
                  themeController,
                  fontSize: 18,
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: 0.85,
                    minHeight: 5,
                    backgroundColor: AppColor.getSlatePreviewColor(
                      themeController.isDarkMode.value,
                    ),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColor.successGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                _buildSummaryRow(
                  AppString.completedStatus,
                  '662',
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(AppString.active, '0', themeController),
                const SizedBox(height: 8),
                _buildSummaryRow(AppString.openStatus, '30', themeController),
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
                _buildBoldText(
                  AppString.recentScreenshotsHeader,
                  themeController,
                ),
                const SizedBox(height: 4),
                _buildMutedText(AppString.today1120AmSub, themeController),
                const SizedBox(height: 14),
                SizedBox(
                  height: 380,
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        _buildScreenshotPreviewItem(
                          'Namrata Rathod',
                          'HRMS',
                          themeController,
                        ),
                        const SizedBox(height: 16),
                        _buildScreenshotPreviewItem(
                          'Het Lodariya',
                          'TrueYou',
                          themeController,
                        ),
                        const SizedBox(height: 16),
                        _buildScreenshotPreviewItem(
                          'Tushar Kachariya',
                          'Kavera',
                          themeController,
                        ),
                        const SizedBox(height: 16),
                        _buildScreenshotPreviewItem(
                          'Nilesh Paradva',
                          'Kwinashi',
                          themeController,
                        ),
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
                _buildBoldText(AppString.supportHeader, themeController),
                const SizedBox(height: 4),
                _buildMutedText(AppString.available247Sub, themeController),
                const SizedBox(height: 12),
                _buildSummaryRow(
                  AppString.openATicketLabel,
                  AppString.contactLabel,
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildSummaryRow(
                  AppString.adminEmployeeStats,
                  AppString.adminEmployeeCountRatio,
                  themeController,
                ),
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
                _buildBoldText(AppString.desktopAppHeader, themeController),
                const SizedBox(height: 4),
                _buildMutedText(AppString.latestVersionSub, themeController),
                const SizedBox(height: 12),
                _buildDownloadRow(
                  AppString.downloadForWindows,
                  controller,
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildDownloadRow(
                  AppString.downloadForMacIntel,
                  controller,
                  themeController,
                ),
                const SizedBox(height: 8),
                _buildDownloadRow(
                  AppString.downloadForMacSilicon,
                  controller,
                  themeController,
                ),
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

  Widget _buildGridMetricCard(
    String label,
    String value,
    String subtext,
    ThemeController themeController,
  ) {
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

  Widget _buildProjectProgressBar(
    String name,
    String timeText,
    double value,
    ThemeController themeController,
  ) {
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
            backgroundColor: AppColor.getSlatePreviewColor(
              themeController.isDarkMode.value,
            ),
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppColor.primaryButton,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLeaveRequestItem({
    required String name,
    required String date,
    required String leaveType,
    required String duration,
    required String reasonToApply,
    required VoidCallback onApprove,
    required VoidCallback onReject,
    required ThemeController themeController,
  }) {
    final bool isDark = themeController.isDarkMode.value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Member Name & Date
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: _buildBoldText(name, themeController, fontSize: 14),
            ),
            const SizedBox(width: 8),
            _buildMutedText(date, themeController),
          ],
        ),

        const SizedBox(height: 4),

        // Leave Type & Duration Badges Row
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColor.getNavActiveBgColor(isDark),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                leaveType,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColor.primaryButton,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '· $duration',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColor.getSubtitleTextColor(isDark),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        // Reason Box (Why applied for leave)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColor.getInputFillColor(isDark),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.5),
              width: 1.0,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 1.0),
                child: Icon(
                  AppIcon.infoOutline,
                  size: 14,
                  color: AppColor.primaryButton,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Reason: $reasonToApply',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColor.getTitleTextColor(isDark),
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Approve & Reject Buttons Row
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: onApprove,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  side: const BorderSide(color: Color(0xFF10B981)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: isDark
                      ? const Color(0xFF064E3B).withValues(alpha: 0.4)
                      : const Color(0xFFECFDF5),
                ),
                child: const Text(
                  AppString.approveBtn,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF059669),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                onPressed: onReject,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  side: const BorderSide(color: Color(0xFFEF4444)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: isDark
                      ? const Color(0xFF7F1D1D).withValues(alpha: 0.4)
                      : const Color(0xFFFEF2F2),
                  ),
                child: const Text(
                  AppString.rejectBtn,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildItemDivider(ThemeController themeController) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Divider(
        color: AppColor.getInputBorderColor(themeController.isDarkMode.value)
            .withValues(alpha: 0.4),
        height: 1,
      ),
    );
  }

  Widget _buildScreenshotPreviewItem(
    String member,
    String project,
    ThemeController themeController,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColor.getSlatePreviewColor(
                themeController.isDarkMode.value,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              AppString.screenshotPreviewText,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColor.getSubtitleTextColor(
                  themeController.isDarkMode.value,
                ),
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

  Widget _buildBoldText(
    String text,
    ThemeController themeController, {
    double fontSize = 17,
  }) {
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
          color: AppColor.getSubtitleTextColor(
            themeController.isDarkMode.value,
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    String value,
    ThemeController themeController,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: _buildMutedText(label, themeController)),
        _buildBoldText(value, themeController, fontSize: 14),
      ],
    );
  }

  Widget _buildDownloadRow(
    String label,
    TeamOverviewController controller,
    ThemeController themeController,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildMutedText(label, themeController),
        GestureDetector(
          onTap: controller.onDownloadApp,
          child: const Text(
            AppString.downloadLink,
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
