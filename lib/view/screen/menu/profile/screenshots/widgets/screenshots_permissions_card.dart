// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/screenshots/screenshots_settings_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class ScreenshotsPermissionsCard extends StatelessWidget {
  const ScreenshotsPermissionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ScreenshotsSettingsController controller =
        Get.find<ScreenshotsSettingsController>();
    final ThemeController themeController = Get.find<ThemeController>();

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
              AppString.permissionsHeader,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 14),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 14),

            // Switch Row 1: Employees can delete screenshots
            _buildPermissionSwitchRow(
              title: AppString.employeesCanDeleteScreenshotsLabel,
              value: controller.employeesCanDeleteScreenshots.value,
              onChanged: controller.toggleEmployeesCanDelete,
              isDark: isDark,
            ),

            _buildDivider(isDark),

            // Switch Row 2: Project managers can delete screenshots
            _buildPermissionSwitchRow(
              title: AppString.projectManagersCanDeleteScreenshotsLabel,
              value: controller.projectManagersCanDeleteScreenshots.value,
              onChanged: controller.toggleProjectManagersCanDelete,
              isDark: isDark,
            ),

            _buildDivider(isDark),

            // Switch Row 3: Employees can view their own screenshots
            _buildPermissionSwitchRow(
              title: AppString.employeesCanViewTheirOwnScreenshotsLabel,
              value: controller.employeesCanViewTheirOwnScreenshots.value,
              onChanged: controller.toggleEmployeesCanViewTheirOwn,
              isDark: isDark,
            ),

            _buildDivider(isDark),

            // Switch Row 4: Allow screenshot downloads
            _buildPermissionSwitchRow(
              title: AppString.allowScreenshotDownloadsLabel,
              subtitle: AppString.allowScreenshotDownloadsSub,
              value: controller.allowScreenshotDownloads.value,
              onChanged: controller.toggleAllowScreenshotDownloads,
              isDark: isDark,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildPermissionSwitchRow({
    required String title,
    String? subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColor.getTitleTextColor(isDark),
                          height: 1.3,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      AppIcon.infoOutline,
                      size: 15,
                      color: AppColor.getInputHintColor(isDark),
                    ),
                  ],
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          Switch(
            value: value,
            activeColor: AppColor.primaryButton,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Divider(
        color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
        height: 1,
      ),
    );
  }
}
