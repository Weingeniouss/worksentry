// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/roles_permissions/roles_permissions_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';
import 'package:worksentry/view/utils/widgets/common_switch.dart';

import 'widgets/bottom_save_bar.dart';
import 'widgets/change_history_tab_card.dart';
import 'widgets/editing_role_card.dart';
import 'widgets/permission_group_card.dart';
import 'widgets/privacy_settings_tab_card.dart';
import 'widgets/roles_permissions_header.dart';
import 'widgets/roles_tab_bar.dart';
import 'widgets/user_exceptions_tab_card.dart';

class RolesPermissionsScreen extends StatelessWidget {
  const RolesPermissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RolesPermissionsController controller =
        Get.isRegistered<RolesPermissionsController>()
            ? Get.find<RolesPermissionsController>()
            : Get.put(RolesPermissionsController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(body: setRole(controller, themeController));
  }

  Widget setRole(
    RolesPermissionsController controller,
    ThemeController themeController,
  ) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header Bar
                const RolesPermissionsHeader(),

                const SizedBox(height: 16),

                // Tab Bar (Role permissions, User exceptions, Privacy settings, Change history)
                const RolesTabBar(),

                const SizedBox(height: 16),

                // Tab Views
                Obx(() {
                  final int activeTab = controller.selectedTab.value;

                  if (activeTab == 1) {
                    // User exceptions tab view
                    return const UserExceptionsTabCard();
                  }

                  if (activeTab == 2) {
                    // Privacy settings tab view
                    return const PrivacySettingsTabCard();
                  }

                  if (activeTab == 3) {
                    // Change history view
                    return const ChangeHistoryTabCard();
                  }

                  // Default Tab 0: Role permissions view
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Editing Role Selector Card
                      const EditingRoleCard(),

                      const SizedBox(height: 14),

                      // Module Dropdown & Only Changes Switch Row
                      _buildModuleFilterRow(themeController, controller),

                      const SizedBox(height: 14),

                      // Info Banner Card (Admins (5) always have full access)
                      _buildAdminsInfoBanner(themeController),

                      const SizedBox(height: 20),

                      // Permission Groups Section Header
                      _buildPermissionGroupsHeader(
                        themeController,
                        controller,
                      ),

                      const SizedBox(height: 14),

                      // Permission Group Cards List
                      Column(
                        children: controller.permissionGroups
                            .asMap()
                            .entries
                            .map<Widget>((entry) {
                              final int idx = entry.key;
                              final group = entry.value;

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 14.0),
                                child: PermissionGroupCard(
                                  group: group,
                                  groupIndex: idx,
                                ),
                              );
                            })
                            .toList(),
                      ),
                    ],
                  );
                }),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),

        // Fixed Bottom Save Bar
        const BottomSaveBar(),
      ],
    );
  }

  Widget _buildModuleFilterRow(
    ThemeController themeController,
    RolesPermissionsController controller,
  ) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Row(
        children: [
          SizedBox(
            width: 150,
            child: CommonDropdownField(
              label: '',
              valueText: controller.selectedModule.value,
              hintText: AppString.allModulesHint,
              items: controller.moduleOptions,
              onItemSelected: controller.selectModule,
            ),
          ),
          const Spacer(),
          Text(
            AppString.onlyChangesLabel,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColor.getSubtitleTextColor(isDark),
            ),
          ),
          const SizedBox(width: 6),
          Obx(
            () => CommonSwitch(
              value: controller.onlyChanges.value,
              onChanged: controller.toggleOnlyChanges,
            ),
          ),
        ],
      );
    });
  }

  Widget _buildAdminsInfoBanner(ThemeController themeController) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColor.getNavActiveBgColor(isDark),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: AppColor.primaryButton,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(
                AppIcon.infoOutline,
                size: 15,
                color: AppColor.white,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    AppString.adminsFullAccessTitle,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColor.primaryButton,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    AppString.adminsFullAccessSub,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildPermissionGroupsHeader(
    ThemeController themeController,
    RolesPermissionsController controller,
  ) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int totalGroups = controller.permissionGroups.length;

      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${AppString.permissionGroupsHeaderPrefix}$totalGroups',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: AppColor.getTitleTextColor(isDark),
            ),
          ),
          GestureDetector(
            onTap: controller.resetToDefault,
            child: const Text(
              AppString.resetToDefaultsLink,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColor.primaryButton,
              ),
            ),
          ),
        ],
      );
    });
  }
}
