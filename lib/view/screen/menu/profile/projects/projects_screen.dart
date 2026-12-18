// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/projects/projects_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/profile/projects/new_project/widgets/common_dropdown_field.dart';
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

          const SizedBox(height: 20),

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

          const SizedBox(height: 16),

          // Search Field & Create Project Action Bar
          _buildSearchAndActionsBar(themeController, controller),

          const SizedBox(height: 14),

          // Filters & View Controls Bar (Status, Table/Board, Columns, Export)
          _buildFiltersAndControlsBar(themeController, controller),

          const SizedBox(height: 18),

          // 5 Metric Summary Cards Bar
          const ProjectsMetricSummaryCard(),

          const SizedBox(height: 24),

          // Section Title: Ongoing projects · Today
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            return Text(
              AppString.ongoingProjectsToday,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            );
          }),

          const SizedBox(height: 14),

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

          const SizedBox(height: 16),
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
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => controller.selectTab(0),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: selectedTab == 0
                      ? AppColor.primaryButton
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  AppString.activeTabLabel,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: selectedTab == 0
                        ? AppColor.white
                        : AppColor.getSubtitleTextColor(isDark),
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () => controller.selectTab(1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: selectedTab == 1
                      ? AppColor.primaryButton
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  AppString.archivedTabLabel,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: selectedTab == 1
                        ? AppColor.white
                        : AppColor.getSubtitleTextColor(isDark),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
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
                borderRadius: BorderRadius.circular(14),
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
              child: TextField(
                controller: controller.searchController,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColor.getTitleTextColor(isDark),
                ),
                decoration: InputDecoration(
                  hintText: AppString.searchNameOrProjectIdHint,
                  hintStyle: TextStyle(
                    fontSize: 13,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                  prefixIcon: Icon(
                    AppIcon.search,
                    color: AppColor.getInputHintColor(isDark),
                    size: 20,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          CommonButton(
            text: AppString.createProjectBtnText,
            onPressed: controller.onNewProject,
            width: 130,
            height: 42,
            fontSize: 12,
            borderRadius: 10,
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
      final int selectedViewMode = controller.selectedViewMode.value;

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            // Status Dropdown
            SizedBox(
              width: 140,
              child: CommonDropdownField(
                label: '',
                valueText: controller.selectedStatus.value,
                hintText: AppString.allStatusesHint,
                items: controller.statusOptions,
                onItemSelected: controller.selectStatus,
              ),
            ),

            const SizedBox(width: 8),

            // Table / Board View Mode Toggle
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: AppColor.getSegmentTrackColor(isDark),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColor.getInputBorderColor(isDark),
                  width: 1.0,
                ),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => controller.selectViewMode(0),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: selectedViewMode == 0
                            ? AppColor.getCardColor(isDark)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            AppIcon.tableRows,
                            size: 14,
                            color: selectedViewMode == 0
                                ? AppColor.primaryButton
                                : AppColor.getSubtitleTextColor(isDark),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            AppString.tableMode,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: selectedViewMode == 0
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: selectedViewMode == 0
                                  ? (isDark
                                        ? AppColor.white
                                        : AppColor.primaryButton)
                                  : AppColor.getSubtitleTextColor(isDark),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => controller.selectViewMode(1),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: selectedViewMode == 1
                            ? AppColor.getCardColor(isDark)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            AppIcon.viewWeek,
                            size: 14,
                            color: selectedViewMode == 1
                                ? AppColor.primaryButton
                                : AppColor.getSubtitleTextColor(isDark),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            AppString.boardMode,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: selectedViewMode == 1
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: selectedViewMode == 1
                                  ? (isDark
                                        ? AppColor.white
                                        : AppColor.primaryButton)
                                  : AppColor.getSubtitleTextColor(isDark),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // Columns Button
            OutlinedButton.icon(
              onPressed: controller.onColumnsTap,
              icon: Icon(
                AppIcon.viewColumn,
                size: 16,
                color: AppColor.getTitleTextColor(isDark),
              ),
              label: Text(
                AppString.columnsBtnText,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 12,
                ),
                side: BorderSide(color: AppColor.getInputBorderColor(isDark)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(width: 6),

            // Export Button
            OutlinedButton.icon(
              onPressed: controller.onExport,
              icon: Icon(
                AppIcon.fileDownload,
                size: 16,
                color: AppColor.getTitleTextColor(isDark),
              ),
              label: Text(
                AppString.exportBtnText,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 12,
                ),
                side: BorderSide(color: AppColor.getInputBorderColor(isDark)),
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
}
