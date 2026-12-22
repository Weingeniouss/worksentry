// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/roles_permissions/roles_permissions_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class RolesTabBar extends StatelessWidget {
  const RolesTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    final RolesPermissionsController controller =
        Get.find<RolesPermissionsController>();
    final ThemeController themeController = Get.find<ThemeController>();

    final List<String> tabs = [
      AppString.rolePermissionsTab,
      AppString.userExceptionsTab,
      AppString.privacySettingsTab,
      AppString.changeHistoryTab,
    ];

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int selectedTab = controller.selectedTab.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColor.getSegmentTrackColor(isDark),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: List.generate(tabs.length, (index) {
            final bool isSelected = selectedTab == index;
            final String title = tabs[index];

            return Expanded(
              child: GestureDetector(
                onTap: () => controller.selectTab(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? (isDark
                            ? AppColor.primaryButton
                            : AppColor.getNavActiveBgColor(isDark))
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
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
}
