// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/reports_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_padding.dart';

import 'widgets/report_item_card.dart';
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
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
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
                    Icons.calendar_month_outlined,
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
                    Icons.tune_rounded,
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

        const SizedBox(height: 20),

        // Reports Category Cards List
        Obx(() {
          return Column(
            children: controller.reportsList.map<Widget>((report) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ReportItemCard(
                  report: report,
                  onTap: () => controller.onReportCategoryTap(report),
                ),
              );
            }).toList(),
          );
        }),

        const SizedBox(height: 16),
      ],
    );
  }
}
