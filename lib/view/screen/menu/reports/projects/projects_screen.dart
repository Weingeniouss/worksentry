// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/projects/projects_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/project_card.dart';
import 'widgets/projects_header.dart';
import 'widgets/projects_metric_summary_card.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProjectsController controller = Get.isRegistered<ProjectsController>()
        ? Get.find<ProjectsController>()
        : Get.put(ProjectsController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const ProjectsHeader(),

          SizedBox(height: Get.height * 0.022),

          // Main Scrollable Content Section
          Expanded(child: _buildProjectsContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildProjectsContent(
    ThemeController themeController,
    ProjectsController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Active / Archived Segment Toggle Bar
          _buildActiveArchivedToggle(themeController, controller),

          SizedBox(height: Get.height * 0.018),

          // Search Field & Create Project Action Bar
          _buildSearchAndActionsBar(themeController, controller),

          SizedBox(height: Get.height * 0.016),

          // Filters & View Controls Bar (Status, Table/Board, Columns, Export)
          _buildFiltersAndControlsBar(themeController, controller),

          SizedBox(height: Get.height * 0.02),

          // 5 Metric Summary Cards Bar
          const ProjectsMetricSummaryCard(),

          SizedBox(height: Get.height * 0.025),

          // Section Title: Ongoing projects · Today
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            return Text(
              AppString.ongoingProjectsToday,
              style: TextStyle(
                fontSize: Get.width * 0.045,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            );
          }),

          SizedBox(height: Get.height * 0.016),

          // Filtered Project Cards List
          Obx(() {
            final projects = controller.filteredProjects;
            return Column(
              children: projects.map<Widget>((project) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: ProjectCard(
                    project: project,
                    onTap: () => controller.onProjectTap(project),
                  ),
                );
              }).toList(),
            );
          }),

          SizedBox(height: Get.height * 0.018),
        ],
      ),
    );
  }

  Widget _buildActiveArchivedToggle(
    ThemeController themeController,
    ProjectsController controller,
  ) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int selectedTab = controller.selectedTab.value;

      return Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: AppColor.getSegmentTrackColor(isDark),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTabSegment(
              title: AppString.activeTabLabel,
              countStr: '56',
              isSelected: selectedTab == 0,
              onTap: () => controller.selectTab(0),
              isDark: isDark,
            ),
            _buildTabSegment(
              title: AppString.archivedTabLabel,
              countStr: '0',
              isSelected: selectedTab == 1,
              onTap: () => controller.selectTab(1),
              isDark: isDark,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildTabSegment({
    required String title,
    required String countStr,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark ? AppColor.primaryButton : AppColor.getNavActiveBgColor(isDark))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected
                    ? (isDark ? AppColor.white : AppColor.primaryButton)
                    : AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected
                    ? (isDark
                        ? Colors.white.withValues(alpha: 0.2)
                        : AppColor.primaryButton.withValues(alpha: 0.15))
                    : AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                countStr,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: isSelected
                      ? (isDark ? AppColor.white : AppColor.primaryButton)
                      : AppColor.getSubtitleTextColor(isDark),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchAndActionsBar(
    ThemeController themeController,
    ProjectsController controller,
  ) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.getInputFillColor(isDark),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColor.getInputBorderColor(isDark),
                  width: 1.0,
                ),
              ),
              child: TextField(
                controller: controller.searchController,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColor.getTitleTextColor(isDark),
                ),
                decoration: InputDecoration(
                  hintText: AppString.searchNameOrProjectIdHint,
                  hintStyle: TextStyle(
                    fontSize: 12,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                  prefixIcon: Icon(
                    AppIcon.search,
                    color: AppColor.getInputHintColor(isDark),
                    size: 18,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          CommonButton(
            text: AppString.createProjectBtnText,
            onPressed: controller.onNewProject,
            width: 145,
            height: 42,
            borderRadius: 10,
            fontSize: 12.5,
          ),
        ],
      );
    });
  }

  Widget _buildFiltersAndControlsBar(
    ThemeController themeController,
    ProjectsController controller,
  ) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            SizedBox(
              width: 135,
              child: CommonDropdownField(
                label: '',
                valueText: controller.selectedStatus.value,
                hintText: AppString.allStatusesHint,
                items: controller.statusOptions,
                onItemSelected: controller.selectStatus,
              ),
            ),
            const SizedBox(width: 8),

            // Table / Board Toggle
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: AppColor.getSegmentTrackColor(isDark),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  _buildIconToggle(
                    icon: AppIcon.tableRows,
                    isSelected: controller.selectedViewMode.value == 0,
                    onTap: () => controller.selectViewMode(0),
                    isDark: isDark,
                  ),
                  _buildIconToggle(
                    icon: AppIcon.viewColumn,
                    isSelected: controller.selectedViewMode.value == 1,
                    onTap: () => controller.selectViewMode(1),
                    isDark: isDark,
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // Columns Button
            OutlinedButton.icon(
              onPressed: controller.onColumnsTap,
              icon: Icon(
                AppIcon.layers,
                size: 15,
                color: AppColor.getTitleTextColor(isDark),
              ),
              label: Text(
                AppString.columnsBtnText,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                side: BorderSide(
                  color: AppColor.getInputBorderColor(isDark),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(width: 8),

            // Export Button
            OutlinedButton.icon(
              onPressed: controller.onExport,
              icon: Icon(
                AppIcon.fileDownload,
                size: 15,
                color: AppColor.getTitleTextColor(isDark),
              ),
              label: Text(
                AppString.exportBtnText,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                side: BorderSide(
                  color: AppColor.getInputBorderColor(isDark),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildIconToggle({
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark ? AppColor.primaryButton : AppColor.getNavActiveBgColor(isDark))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 16,
          color: isSelected
              ? (isDark ? AppColor.white : AppColor.primaryButton)
              : AppColor.getSubtitleTextColor(isDark),
        ),
      ),
    );
  }
}
