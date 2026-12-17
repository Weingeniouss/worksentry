// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/screenshots_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/project_metric_summary_card.dart';
import 'widgets/screenshot_capture_card.dart';
import 'widgets/screenshots_header.dart';

class ScreenshotsScreen extends StatelessWidget {
  const ScreenshotsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ScreenshotsController controller =
        Get.isRegistered<ScreenshotsController>()
            ? Get.find<ScreenshotsController>()
            : Get.put(ScreenshotsController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const ScreenshotsHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildScreenshotsContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildScreenshotsContent(
    ThemeController themeController,
    ScreenshotsController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Filter & Download Container Bar
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            return Container(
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
                    Icons.tune_rounded,
                    size: 20,
                    color: AppColor.getLabelTextColor(isDark),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      AppString.filtersLabel,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.south_rounded,
                      size: 20,
                      color: AppColor.getLabelTextColor(isDark),
                    ),
                    onPressed: controller.onDownloadTap,
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 20),

          // Project Detailed Metric Summary Card
          const ProjectMetricSummaryCard(),

          const SizedBox(height: 18),

          // Action Links (+ Add manual time, Manual time requests)
          GestureDetector(
            onTap: controller.onAddManualTime,
            child: const Text(
              AppString.addManualTimeBtn,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.primaryButton,
              ),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: controller.onManualTimeRequests,
            child: const Text(
              AppString.manualTimeRequestsLink,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.linkBlue,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // View Segment Toggle Bar (Every 10 min vs All screenshots)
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

          // Export All Link
          GestureDetector(
            onTap: controller.onExportAll,
            child: const Text(
              AppString.exportAllLink,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.linkBlue,
              ),
            ),
          ),

          const SizedBox(height: 18),

          // Screenshot Capture Cards List
          Obx(() {
            final items = controller.screenshotsList;
            return Column(
              children: items.map<Widget>((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: ScreenshotCaptureCard(item: item),
                );
              }).toList(),
            );
          }),

          const SizedBox(height: 12),

          // Timeline Notice at Bottom
          Center(
            child: Obx(
              () => Text(
                AppString.timelineContinuesNote,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColor.getSubtitleTextColor(
                    themeController.isDarkMode.value,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
