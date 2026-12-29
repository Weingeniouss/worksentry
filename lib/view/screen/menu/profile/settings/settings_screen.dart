// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/settings/settings_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsController controller = Get.isRegistered<SettingsController>()
        ? Get.find<SettingsController>()
        : Get.put(SettingsController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar
          _buildHeader(themeController),

          SizedBox(height: Get.height * 0.022),

          // Scrollable Settings Cards Content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Surbhi Soni User Info Card
                  _buildUserCard(themeController),

                  SizedBox(height: Get.height * 0.018),

                  // Section 1: Account & workspace Card
                  _buildSettingsSectionCard(
                    title: AppString.accountAndWorkspaceHeader,
                    items: [
                      AppString.profileSettings,
                      AppString.workspaceSettings,
                      AppString.roleChangeLog,
                      AppString.rolesAndPermissions,
                    ],
                    controller: controller,
                    themeController: themeController,
                  ),

                  SizedBox(height: Get.height * 0.018),

                  // Section 2: Work management Card
                  _buildSettingsSectionCard(
                    title: AppString.workManagementHeader,
                    items: [
                      AppString.screenshots,
                      AppString.attendanceTitle,
                      AppString.timesheetsTitle,
                      AppString.trackerSettings,
                      AppString.tasks,
                      AppString.productivity,
                    ],
                    controller: controller,
                    themeController: themeController,
                  ),

                  SizedBox(height: Get.height * 0.018),

                  // Section 3: Preferences Card
                  _buildSettingsSectionCard(
                    title: AppString.preferencesHeader,
                    items: [
                      AppString.notificationsSettings,
                      AppString.emailReportsSettings,
                      AppString.billingSettings,
                    ],
                    controller: controller,
                    themeController: themeController,
                  ),

                  SizedBox(height: Get.height * 0.025),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(ThemeController themeController) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: Icon(
                  AppIcon.chevronLeft,
                  color: AppColor.getTitleTextColor(isDark),
                  size: 28,
                ),
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.only(right: 6),
              ),
              Text(
                AppString.settingsTitle,
                style: TextStyle(
                  fontSize: Get.width * 0.055,
                  fontWeight: FontWeight.w800,
                  color: AppColor.getTitleTextColor(isDark),
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
          Text(
            AppString.appName,
            style: TextStyle(
              fontSize: Get.width * 0.04,
              fontWeight: FontWeight.w800,
              color: AppColor.primaryButton,
            ),
          ),
        ],
      );
    });
  }

  Widget _buildUserCard(ThemeController themeController) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.2)
                  : Colors.black.withValues(alpha: 0.02),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColor.getNavActiveBgColor(isDark),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                'SS',
                style: TextStyle(
                  fontSize: Get.width * 0.045,
                  fontWeight: FontWeight.w800,
                  color: AppColor.primaryButton,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppString.profileName,
                  style: TextStyle(
                    fontSize: Get.width * 0.042,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  AppString.weingeniousTechnocrats,
                  style: TextStyle(
                    fontSize: Get.width * 0.033,
                    fontWeight: FontWeight.w400,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _buildSettingsSectionCard({
    required String title,
    required List<String> items,
    required SettingsController controller,
    required ThemeController themeController,
  }) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.2)
                  : Colors.black.withValues(alpha: 0.02),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: Get.width * 0.04,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 16),
            Column(
              children: items.asMap().entries.map((entry) {
                final int idx = entry.key;
                final String itemText = entry.value;

                return Column(
                  children: [
                    if (idx > 0)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Divider(
                          color: AppColor.getInputBorderColor(isDark)
                              .withValues(alpha: 0.4),
                          height: 1,
                        ),
                      ),
                    GestureDetector(
                      onTap: () => controller.onItemTap(itemText),
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              itemText,
                              style: TextStyle(
                                fontSize: Get.width * 0.035,
                                fontWeight: FontWeight.w500,
                                color: AppColor.getTitleTextColor(isDark),
                              ),
                            ),
                            Icon(
                              AppIcon.chevronRight,
                              size: 20,
                              color: AppColor.getInputHintColor(isDark),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      );
    });
  }
}
