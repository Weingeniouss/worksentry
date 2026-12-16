// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/teams_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/empty_teams_card.dart';

class TeamsScreen extends StatelessWidget {
  const TeamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TeamsController controller = Get.isRegistered<TeamsController>()
        ? Get.find<TeamsController>()
        : Get.put(TeamsController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            return Row(
              children: [
                IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(
                    Icons.chevron_left_rounded,
                    color: AppColor.getTitleTextColor(isDark),
                    size: 28,
                  ),
                  constraints: const BoxConstraints(),
                  padding: const EdgeInsets.only(right: 12),
                ),
                Text(
                  AppString.teamsTitle,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            );
          }),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildTeamsContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildTeamsContent(
    ThemeController themeController,
    TeamsController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Input Bar Container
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
                  hintText: AppString.searchTeamsPeopleHint,
                  hintStyle: TextStyle(
                    fontSize: 14,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: AppColor.getInputHintColor(isDark),
                    size: 22,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      Icons.tune_rounded,
                      color: AppColor.getLabelTextColor(isDark),
                      size: 20,
                    ),
                    onPressed: controller.onFilterTap,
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

          const SizedBox(height: 20),

          // Empty Teams Card
          const EmptyTeamsCard(),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
