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

          // Main Scrollable Body Content
          Expanded(child: _buildReportContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildReportContent(
    ThemeController themeController,
    ProductivityReportController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Per department vs Per member Segment Bar
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            final int selectedSegment = controller.selectedViewSegment.value;

            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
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
                                ? AppColor.primaryButton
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

          // Date & Filter Selector Card
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            return GestureDetector(
              onTap: controller.onFilterTap,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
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
                        AppString.dec4Filters,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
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

          // Dynamic Metrics based on Per Department (0) vs Per Member (1)
          Obx(() {
            final bool isMemberView = controller.selectedViewSegment.value == 1;

            return Column(
              children: [
                // Working Time Royal Blue Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22.0),
                  decoration: BoxDecoration(
                    color: AppColor.primaryButton,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.primaryButton.withValues(alpha: 0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        AppString.workingTimeLabel,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColor.white,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        isMemberView ? '5h 22m' : AppString.workingTimeVal,
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w800,
                          color: AppColor.white,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Time Per Day Card
                const TimePerDayCard(),

                const SizedBox(height: 20),

                // Productive Apps Card
                AppsBreakdownCard(
                  headerTitle: isMemberView
                      ? 'Productive apps · 5 apps'
                      : AppString.productiveAppsHeader,
                  appsList: isMemberView
                      ? [
                          AppUsageItem(appName: 'Sentry', timeText: '1h 46m'),
                          AppUsageItem(appName: 'V', timeText: '0h 23m'),
                          AppUsageItem(appName: 'C', timeText: '0h 22m'),
                          AppUsageItem(appName: 'Github', timeText: '0h 10m'),
                          AppUsageItem(appName: 'Go', timeText: '0h 01m'),
                        ]
                      : [
                          AppUsageItem(appName: 'C', timeText: '26h 12m'),
                          AppUsageItem(appName: 'Go', timeText: '18h 23m'),
                          AppUsageItem(appName: 'V', timeText: '7h 05m'),
                          AppUsageItem(appName: 'Sentry', timeText: '6h 36m'),
                          AppUsageItem(appName: 'Github', timeText: '1h 39m'),
                          AppUsageItem(appName: 'Claude', timeText: '0h 34m'),
                        ],
                  viewAllText: isMemberView ? null : AppString.viewAll19Link,
                  onViewAllTap: isMemberView
                      ? null
                      : controller.onViewAllProductiveApps,
                ),

                const SizedBox(height: 18),

                // Non-productive Apps Card
                AppsBreakdownCard(
                  headerTitle: isMemberView
                      ? 'Non-productive apps · 0 apps'
                      : AppString.nonProductiveAppsHeader,
                  emptyText: isMemberView ? 'None in this range' : null,
                  appsList: isMemberView
                      ? []
                      : [
                          AppUsageItem(appName: 'Max', timeText: '0h 02m'),
                          AppUsageItem(appName: 'Moz', timeText: '0h 01m'),
                        ],
                ),

                const SizedBox(height: 18),

                // Neutral Apps Card
                AppsBreakdownCard(
                  headerTitle: isMemberView
                      ? 'Neutral apps · 6 apps'
                      : AppString.neutralAppsHeader,
                  appsList: isMemberView
                      ? [
                          AppUsageItem(
                              appName: 'Arpit.R@Weingenious.In',
                              timeText: '0h 11m'),
                          AppUsageItem(
                              appName: '(3) Arpit.R@Weingenious.In',
                              timeText: '0h 02m'),
                          AppUsageItem(
                              appName: '(1) Arpit.R@Weingenious.In',
                              timeText: '0h 02m'),
                          AppUsageItem(appName: 'Tab Switch', timeText: '0h 02m'),
                          AppUsageItem(appName: 'Settings', timeText: '0h 01m'),
                          AppUsageItem(
                              appName: '(2) Arpit.R@Weingenious.In',
                              timeText: '0h 01m'),
                        ]
                      : [
                          AppUsageItem(appName: 'Go', timeText: '13h 25m'),
                          AppUsageItem(appName: 'C', timeText: '1h 48m'),
                          AppUsageItem(appName: 'Tab Switch', timeText: '1h 16m'),
                        ],
                ),
              ],
            );
          }),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
