// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/productivity_report_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/apps_breakdown_card.dart';
import 'widgets/productivity_header.dart';
import 'widgets/time_per_day_card.dart';

class ProductivityReportScreen extends StatelessWidget {
  const ProductivityReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductivityReportController controller =
        Get.isRegistered<ProductivityReportController>()
            ? Get.find<ProductivityReportController>()
            : Get.put(ProductivityReportController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const ProductivityHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildProductivityContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildProductivityContent(
    ThemeController themeController,
    ProductivityReportController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Department vs Member Segment Toggle Bar
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            final int selectedSegment = controller.selectedViewSegment.value;

            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColor.getSegmentTrackColor(isDark),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: List.generate(controller.viewSegments.length, (index) {
                  final bool isSelected = selectedSegment == index;
                  final String tabTitle = controller.viewSegments[index];

                  return Expanded(
                    child: GestureDetector(
                      onTap: () => controller.selectViewSegment(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColor.getCardColor(isDark)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: isDark
                                        ? Colors.black.withValues(alpha: 0.3)
                                        : Colors.black.withValues(alpha: 0.05),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ]
                              : [],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          tabTitle,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isSelected
                                ? (isDark ? AppColor.white : AppColor.primaryButton)
                                : AppColor.getSubtitleTextColor(isDark),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            );
          }),

          const SizedBox(height: 16),

          // Date & Filters Button
          GestureDetector(
            onTap: controller.onFilterTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColor.getCardColor(themeController.isDarkMode.value),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColor.getInputBorderColor(
                    themeController.isDarkMode.value,
                  ),
                  width: 1.0,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.tune_rounded,
                    size: 18,
                    color: AppColor.getLabelTextColor(
                      themeController.isDarkMode.value,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    AppString.dec4Filters,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColor.getTitleTextColor(
                        themeController.isDarkMode.value,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Time Per Day Card (Chart / Table)
          const TimePerDayCard(),

          const SizedBox(height: 20),

          // Productive Apps List Card
          AppsBreakdownCard(
            headerTitle: AppString.productiveAppsHeader,
            appsList: [
              AppUsageItem(appName: 'Android Studio', timeText: '4h 12m'),
              AppUsageItem(appName: 'VS Code', timeText: '2h 45m'),
              AppUsageItem(appName: 'Figma', timeText: '1h 30m'),
              AppUsageItem(appName: 'GitKraken', timeText: '0h 45m'),
              AppUsageItem(appName: 'Postman', timeText: '0h 30m'),
            ],
            viewAllText: AppString.viewAll19Link,
            onViewAllTap: controller.onViewAllProductiveApps,
          ),

          const SizedBox(height: 16),

          // Non-Productive Apps List Card
          AppsBreakdownCard(
            headerTitle: AppString.nonProductiveAppsHeader,
            appsList: [
              AppUsageItem(appName: 'YouTube', timeText: '0h 02m'),
              AppUsageItem(appName: 'Facebook', timeText: '0h 01m'),
            ],
          ),

          const SizedBox(height: 16),

          // Neutral Apps List Card
          AppsBreakdownCard(
            headerTitle: AppString.neutralAppsHeader,
            appsList: [
              AppUsageItem(appName: 'Chrome', timeText: '12h 45m'),
              AppUsageItem(appName: 'Slack', timeText: '4h 10m'),
              AppUsageItem(appName: 'Finder', timeText: '1h 20m'),
              AppUsageItem(appName: 'Terminal', timeText: '0h 50m'),
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
