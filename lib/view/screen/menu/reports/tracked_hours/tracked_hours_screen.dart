// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/tracked_hours_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/home/leave/widgets/search_with_download_bar.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/tracked_amount_card.dart';
import 'widgets/tracked_hours_card.dart';
import 'widgets/tracked_hours_header.dart';
import 'widgets/tracked_hours_totals_card.dart';

class TrackedHoursScreen extends StatelessWidget {
  const TrackedHoursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TrackedHoursController controller =
        Get.isRegistered<TrackedHoursController>()
            ? Get.find<TrackedHoursController>()
            : Get.put(TrackedHoursController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top App Bar Header
          const TrackedHoursHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildTrackedHoursContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildTrackedHoursContent(
    ThemeController themeController,
    TrackedHoursController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hours vs Amount Segment Toggle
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

          const SizedBox(height: 14),

          // Subtitle Text: By day · Logged hours
          Obx(
            () => Text(
              AppString.byDayLoggedHours,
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
            onDownloadTap: controller.onDownloadTap,
          ),

          const SizedBox(height: 20),

          // Tracked Cards List (Hours vs Amount)
          Obx(() {
            final bool isAmountView = controller.selectedViewSegment.value == 1;

            if (isAmountView) {
              final amountItems = controller.filteredTrackedAmounts;
              return Column(
                children: amountItems.map<Widget>((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14.0),
                    child: TrackedAmountCard(item: item),
                  );
                }).toList(),
              );
            } else {
              final hourItems = controller.filteredTrackedHours;
              return Column(
                children: hourItems.map<Widget>((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14.0),
                    child: TrackedHoursCard(item: item),
                  );
                }).toList(),
              );
            }
          }),

          const SizedBox(height: 6),

          // Totals Card at Bottom
          const TrackedHoursTotalsCard(),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
