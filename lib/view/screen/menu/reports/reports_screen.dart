// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/reports_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_padding.dart';

import 'widgets/detailed_report_category_card.dart';
import 'widgets/reports_header.dart';
import 'widgets/reports_summary_card.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ReportsController controller = Get.isRegistered<ReportsController>()
        ? Get.find<ReportsController>()
        : Get.put(ReportsController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonPadding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top App Bar Header
            const ReportsHeader(),

            const SizedBox(height: 20),

            _buildReportsContent(themeController, controller),
          ],
        ),
      ),
    );
  }

  Widget _buildReportsContent(
    ThemeController themeController,
    ReportsController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Greeting Overview Header
        Obx(() {
          final bool isDark = themeController.isDarkMode.value;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppString.understandTeamsWork,
                style: TextStyle(
                  fontSize: Get.width * 0.075,
                  fontWeight: FontWeight.w800,
                  color: AppColor.getTitleTextColor(isDark),
                  letterSpacing: -0.5,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                AppString.reportsSubtitle,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColor.getSubtitleTextColor(isDark),
                ),
              ),
            ],
          );
        }),

        const SizedBox(height: 20),

        // Team Range Filter Selector Container
        Obx(() {
          final bool isDark = themeController.isDarkMode.value;
          return GestureDetector(
            onTap: controller.onFilterReportRange,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: AppColor.getCardColor(isDark),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColor.getInputBorderColor(isDark),
                  width: 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isDark
                        ? Colors.black.withValues(alpha: 0.2)
                        : Colors.black.withValues(alpha: 0.02),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    AppIcon.calendarMonth,
                    size: 20,
                    color: AppColor.getLabelTextColor(isDark),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      AppString.reportRangeHint,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                    ),
                  ),
                  Icon(
                    AppIcon.tune,
                    size: 20,
                    color: AppColor.getLabelTextColor(isDark),
                  ),
                ],
              ),
            ),
          );
        }),

        const SizedBox(height: 18),

        // Total Logged Hours Royal Blue Card
        const ReportsSummaryCard(),

        const SizedBox(height: 24),

        // SECTION 1: PEOPLE AND TIME
        _buildSectionHeader(AppString.peopleAndTimeHeader, themeController),
        const SizedBox(height: 14),

        // 1. Employee productivity Card
        DetailedReportCategoryCard(
          icon: AppIcon.trendingUp,
          title: AppString.employeeProductivityTitle,
          description: AppString.employeeProductivitySub,
          filterText: AppString.employeeProductivityFilters,
          actionLinks: [
            ReportActionLink(
              title: AppString.realTimeTitle,
              formatText: AppString.onScreenFormat,
              onTap: () => Get.toNamed(AppRoutes.realTime),
            ),
            ReportActionLink(
              title: AppString.productivity,
              formatText: AppString.onScreenFormat,
              onTap: () => Get.toNamed(AppRoutes.productivityReport),
            ),
            ReportActionLink(
              title: AppString.activityLevel,
              formatText: AppString.excelPdfCsvFormat,
              onTap: () => Get.toNamed(AppRoutes.activityLevelReport),
            ),
            ReportActionLink(
              title: AppString.appsAndWebsites,
              formatText: AppString.excelCsvFormat,
              onTap: () => Get.toNamed(AppRoutes.appsAndWebsitesReport),
            ),
            ReportActionLink(
              title: AppString.screenshots,
              formatText: AppString.onScreenFormat,
              onTap: () => Get.toNamed(AppRoutes.screenshotsReport),
            ),
            ReportActionLink(
              title: AppString.loginActivities,
              formatText: AppString.onScreenFormat,
              onTap: () => Get.toNamed(AppRoutes.loginActivitiesReport),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // 2. Team productivity Card (Coming soon)
        const DetailedReportCategoryCard(
          icon: AppIcon.autoAwesome,
          title: AppString.teamProductivityTitle,
          isComingSoon: true,
          description: AppString.teamProductivitySub,
          filterText: AppString.teamProductivityFilters,
          footerText: AppString.reportsComingSoonFooter,
        ),

        const SizedBox(height: 16),

        // 3. Attendance Card
        DetailedReportCategoryCard(
          icon: AppIcon.calendarMonth,
          title: AppString.attendanceTitle,
          description: AppString.attendanceReportSub,
          filterText: AppString.attendanceReportFilters,
          actionLinks: [
            ReportActionLink(
              title: AppString.attendanceTitle,
              formatText: AppString.excelPdfCsvFormat,
              onTap: () => Get.toNamed(AppRoutes.leave),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // 4. Timesheets Card
        DetailedReportCategoryCard(
          icon: AppIcon.accessTime,
          title: AppString.timesheetsTitle,
          description: AppString.timesheetsSub,
          filterText: AppString.timesheetsFilters,
          actionLinks: [
            ReportActionLink(
              title: AppString.trackedHours,
              formatText: AppString.excelPdfCsvFormat,
              onTap: () => Get.toNamed(AppRoutes.trackedHours),
            ),
            ReportActionLink(
              title: AppString.timesheetApprovalsTitle,
              formatText: AppString.excelPdfCsvFormat,
              onTap: () => Get.toNamed(AppRoutes.manualTime),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // 5. Workload utilization Card
        DetailedReportCategoryCard(
          icon: AppIcon.speed,
          title: AppString.workloadUtilizationTitle,
          description: AppString.workloadUtilizationSub,
          filterText: AppString.workloadUtilizationFilters,
          actionLinks: [
            ReportActionLink(
              title: AppString.workloadTitle,
              formatText: AppString.excelPdfCsvFormat,
              onTap: () => Get.toNamed(AppRoutes.workload),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // 6. Screenshots Card
        DetailedReportCategoryCard(
          icon: AppIcon.cropOriginal,
          title: AppString.screenshotsCardTitle,
          description: AppString.screenshotsCardSub,
          filterText: AppString.screenshotsCardFilters,
          actionLinks: [
            ReportActionLink(
              title: AppString.screenshotsTitle,
              formatText: AppString.onScreenFormat,
              onTap: () => Get.toNamed(AppRoutes.screenshotsReport),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // 7. Login activities Card
        DetailedReportCategoryCard(
          icon: AppIcon.personOutline,
          title: AppString.loginActivitiesCardTitle,
          description: AppString.loginActivitiesCardSub,
          filterText: AppString.loginActivitiesCardFilters,
          actionLinks: [
            ReportActionLink(
              title: AppString.loginActivitiesTitle,
              formatText: AppString.onScreenFormat,
              onTap: () => Get.toNamed(AppRoutes.loginActivitiesReport),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // 8. Real Time Card
        DetailedReportCategoryCard(
          icon: AppIcon.sensors,
          title: AppString.realTimeTitle,
          description: AppString.realTimeCardSub,
          filterText: AppString.realTimeCardFilters,
          actionLinks: [
            ReportActionLink(
              title: AppString.realTimeTitle,
              formatText: AppString.onScreenFormat,
              onTap: () => Get.toNamed(AppRoutes.realTime),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // SECTION 2: PROJECTS AND MONEY
        _buildSectionHeader(AppString.peopleAndTimeHeader, themeController),
        const SizedBox(height: 14),

        // 9. Project progress Card
        DetailedReportCategoryCard(
          icon: AppIcon.folderOpen,
          title: AppString.projectProgressTitle,
          description: AppString.projectProgressSub,
          filterText: AppString.projectProgressFilters,
          actionLinks: [
            ReportActionLink(
              title: AppString.projectsTitle,
              formatText: AppString.excelPdfCsvFormat,
              onTap: () => Get.toNamed(AppRoutes.projects),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // 10. Client billing Card
        DetailedReportCategoryCard(
          icon: AppIcon.ticket,
          title: AppString.clientBillingTitle,
          description: AppString.clientBillingSub,
          filterText: AppString.clientBillingFilters,
          actionLinks: [
            ReportActionLink(
              title: AppString.billingReviewTitle,
              formatText: AppString.excelCsvFormat,
              onTap: () => Get.toNamed(AppRoutes.invoices),
            ),
            ReportActionLink(
              title: AppString.clientInvoicesTitle,
              formatText: AppString.excelPdfCsvFormat,
              onTap: () => Get.toNamed(AppRoutes.invoices),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // 11. Revenue Card (Coming soon)
        const DetailedReportCategoryCard(
          icon: AppIcon.creditCard,
          title: AppString.revenueTitle,
          isComingSoon: true,
          description: AppString.revenueSub,
          filterText: AppString.revenueFilters,
          footerText: AppString.reportsComingSoonFooter,
        ),

        const SizedBox(height: 16),

        // 12. Profitability Card (Coming soon)
        const DetailedReportCategoryCard(
          icon: AppIcon.pieChart,
          title: AppString.profitabilityTitle,
          isComingSoon: true,
          description: AppString.profitabilitySub,
          filterText: AppString.profitabilityFilters,
          footerText: AppString.reportsComingSoonFooter,
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildSectionHeader(String title, ThemeController themeController) {
    return Obx(
      () => Text(
        title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: AppColor.getSubtitleTextColor(
            themeController.isDarkMode.value,
          ),
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}
