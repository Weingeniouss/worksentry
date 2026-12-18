// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/screenshots_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/profile/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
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
          Expanded(
            child: _buildScreenshotsContent(themeController, controller),
          ),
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
          // Top Action Buttons Row (Refresh, Export all, Manual time requests, + Add manual time)
          _buildTopActionButtons(themeController, controller),

          const SizedBox(height: 16),

          // Filter Controls (Member Dropdown, Project Dropdown, Date Selector)
          _buildFilterControls(themeController, controller),

          const SizedBox(height: 16),

          // View Segment Toggle Bar (Every 10 min vs All screenshots)
          _buildViewSegmentToggle(themeController, controller),

          const SizedBox(height: 20),

          // Project Detailed Metric Summary Grid Cards
          const ProjectMetricSummaryCard(),

          const SizedBox(height: 20),

          // Screenshot Capture Cards List
          _buildScreenshotsList(controller),

          const SizedBox(height: 12),

          // Timeline Notice at Bottom
          _buildTimelineNotice(themeController),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildTopActionButtons(
    ThemeController themeController,
    ScreenshotsController controller,
  ) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.refresh_rounded,
              color: AppColor.getTitleTextColor(
                themeController.isDarkMode.value,
              ),
              size: 20,
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: controller.onExportAll,
            icon: Icon(
              AppIcon.fileDownload,
              size: 16,
              color: AppColor.getTitleTextColor(
                themeController.isDarkMode.value,
              ),
            ),
            label: Text(
              AppString.exportAllLink,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColor.getTitleTextColor(
                  themeController.isDarkMode.value,
                ),
              ),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              side: BorderSide(
                color: AppColor.getInputBorderColor(
                  themeController.isDarkMode.value,
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton(
            onPressed: controller.onManualTimeRequests,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              side: BorderSide(
                color: AppColor.getInputBorderColor(
                  themeController.isDarkMode.value,
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              AppString.manualTimeRequestsLink,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColor.getTitleTextColor(
                  themeController.isDarkMode.value,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          CommonButton(
            text: AppString.addManualTimeBtn,
            onPressed: controller.onAddManualTime,
            width: 160,
            height: 40,
            borderRadius: 10,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterControls(
    ThemeController themeController,
    ScreenshotsController controller,
  ) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Obx(
                () => CommonDropdownField(
                  label: '',
                  valueText: controller.selectedMember.value,
                  hintText: 'Select member',
                  items: controller.membersListOptions,
                  onItemSelected: controller.selectMember,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Obx(
                () => CommonDropdownField(
                  label: '',
                  valueText: controller.selectedProject.value,
                  hintText: 'Select project',
                  items: controller.projectsListOptions,
                  onItemSelected: controller.selectProject,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _buildDateRangeNavigator(themeController, controller),
      ],
    );
  }

  Widget _buildDateRangeNavigator(
    ThemeController themeController,
    ScreenshotsController controller,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColor.getCardColor(themeController.isDarkMode.value),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColor.getInputBorderColor(themeController.isDarkMode.value),
          width: 1.0,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: controller.previousDay,
            icon: Icon(
              AppIcon.chevronLeft,
              size: 20,
              color: AppColor.getSubtitleTextColor(
                themeController.isDarkMode.value,
              ),
            ),
            constraints: const BoxConstraints(),
            padding: EdgeInsets.zero,
          ),
          GestureDetector(
            onTap: controller.openDatePickerModal,
            child: Row(
              children: [
                Icon(
                  AppIcon.calendarMonth,
                  size: 18,
                  color: AppColor.getSubtitleTextColor(
                    themeController.isDarkMode.value,
                  ),
                ),
                const SizedBox(width: 8),
                Obx(
                  () => Text(
                    controller.selectedDate.value,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColor.getTitleTextColor(
                        themeController.isDarkMode.value,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: controller.nextDay,
            icon: Icon(
              AppIcon.chevronRight,
              size: 20,
              color: AppColor.getSubtitleTextColor(
                themeController.isDarkMode.value,
              ),
            ),
            constraints: const BoxConstraints(),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  Widget _buildViewSegmentToggle(
    ThemeController themeController,
    ScreenshotsController controller,
  ) {
    return Obx(() {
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
    });
  }

  Widget _buildScreenshotsList(ScreenshotsController controller) {
    return Obx(() {
      final items = controller.screenshotsList;
      return Column(
        children: items.map<Widget>((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14.0),
            child: ScreenshotCaptureCard(item: item),
          );
        }).toList(),
      );
    });
  }

  Widget _buildTimelineNotice(ThemeController themeController) {
    return Center(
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
    );
  }
}
