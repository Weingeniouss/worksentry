// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/activity_level_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/home/leave/widgets/search_with_download_bar.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/activity_by_member_card.dart';
import 'widgets/activity_by_project_card.dart';
import 'widgets/activity_level_header.dart';
import 'widgets/activity_pagination_card.dart';

class ActivityLevelScreen extends StatelessWidget {
  const ActivityLevelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ActivityLevelController controller =
        Get.isRegistered<ActivityLevelController>()
            ? Get.find<ActivityLevelController>()
            : Get.put(ActivityLevelController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top App Bar Header
          const ActivityLevelHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildActivityContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildActivityContent(
    ThemeController themeController,
    ActivityLevelController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Projects vs Members Segment Toggle Bar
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

          // Search Bar with Download Icon
          Obx(() {
            final bool isMembersView = controller.selectedViewSegment.value == 1;

            return SearchWithDownloadBar(
              hintText:
                  isMembersView ? 'Search members' : 'Search members or projects',
              searchController: controller.searchController,
              onFilterTap: controller.onFilterTap,
              onDownloadTap: controller.onDownloadTap,
            );
          }),

          const SizedBox(height: 20),

          // Dynamic Body (By Project vs By Member)
          Obx(() {
            final bool isMembersView = controller.selectedViewSegment.value == 1;

            if (isMembersView) {
              final memberItems = controller.filteredActivityMembers;
              return Column(
                children: [
                  Column(
                    children: memberItems.map<Widget>((item) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14.0),
                        child: ActivityByMemberCard(item: item),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 6),
                  const ActivityPaginationCard(
                    rowsText: 'Rows per page: 10  ·  1–10 of 19',
                    pageText: 'Page 1 of 2',
                  ),
                ],
              );
            } else {
              final projectItems = controller.filteredActivityProjects;
              return Column(
                children: [
                  Column(
                    children: projectItems.map<Widget>((item) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14.0),
                        child: ActivityByProjectCard(item: item),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 6),
                  const ActivityPaginationCard(
                    rowsText: 'Rows per page: 10  ·  1–10 of 47',
                    pageText: 'Page 1 of 5',
                  ),
                ],
              );
            }
          }),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
