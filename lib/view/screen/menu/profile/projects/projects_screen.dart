// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/projects/projects_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/project_card.dart';
import 'widgets/projects_header.dart';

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
          // Projects Title & Subtitle Header
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppString.projectsTitle,
                  style: TextStyle(
                    fontSize: Get.width * 0.075,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  AppString.projectsSummarySub,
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

          // + New Project Primary Button
          CommonButton(
            text: AppString.newProject,
            onPressed: controller.onNewProject,
          ),

          const SizedBox(height: 16),

          // Search Field Container
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            return Container(
              decoration: BoxDecoration(
                color: AppColor.getInputFillColor(isDark),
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
              child: TextField(
                controller: controller.searchController,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColor.getTitleTextColor(isDark),
                ),
                decoration: InputDecoration(
                  hintText: AppString.searchProjectsHint,
                  hintStyle: TextStyle(
                    fontSize: 14,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: AppColor.getInputHintColor(isDark),
                    size: 22,
                  ),
                  suffixIcon: Icon(
                    Icons.tune_rounded,
                    color: AppColor.getLabelTextColor(isDark),
                    size: 20,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
            );
          }),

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
}
