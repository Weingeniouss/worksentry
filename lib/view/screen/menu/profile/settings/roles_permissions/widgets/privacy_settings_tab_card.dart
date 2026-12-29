// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/roles_permissions/roles_permissions_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_switch.dart';

class PrivacySettingsTabCard extends StatelessWidget {
  const PrivacySettingsTabCard({super.key});

  @override
  Widget build(BuildContext context) {
    final RolesPermissionsController controller =
        Get.find<RolesPermissionsController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      final List<Map<String, dynamic>> privacyItems = [
        {
          'title': 'Allow Employee To View Their Screenshot',
          'subtitle': 'Employees can see their own screenshots.',
          'value': controller.allowEmployeeToViewTheirScreenshot.value,
          'onChanged': (bool val) =>
              controller.allowEmployeeToViewTheirScreenshot.value = val,
        },
        {
          'title': 'Enable Screenshot Deleting for Employees',
          'subtitle': 'Employees can delete their own screenshots.',
          'value': controller.enableScreenshotDeletingForEmployees.value,
          'onChanged': (bool val) =>
              controller.enableScreenshotDeletingForEmployees.value = val,
        },
        {
          'title': 'Enable Screenshot Deleting for Project Managers',
          'subtitle':
              'Project managers can delete screenshots of their project members.',
          'value': controller.enableScreenshotDeletingForProjectManagers.value,
          'onChanged': (bool val) => controller
              .enableScreenshotDeletingForProjectManagers.value = val,
        },
        {
          'title': 'Allow Screenshot Downloads',
          'subtitle':
              'When off, nobody below Admin can download screenshots, whatever their permissions say.',
          'value': controller.allowScreenshotDownloads.value,
          'onChanged': (bool val) =>
              controller.allowScreenshotDownloads.value = val,
        },
        {
          'title': 'Project Managers can create projects',
          'subtitle': 'Project managers can create new projects.',
          'value': controller.projectManagersCanCreateProjects.value,
          'onChanged': (bool val) =>
              controller.projectManagersCanCreateProjects.value = val,
        },
        {
          'title': 'Enable manual time editing for Project Managers',
          'subtitle':
              'Project managers can add manual time for their project members.',
          'value': controller.enableManualTimeEditingForProjectManagers.value,
          'onChanged': (bool val) => controller
              .enableManualTimeEditingForProjectManagers.value = val,
        },
        {
          'title': 'Show only assigned projects to Project Managers',
          'subtitle':
              'When on, project managers only see the projects they manage; when off, they see all projects.',
          'value': controller.showOnlyAssignedProjectsToProjectManagers.value,
          'onChanged': (bool val) => controller
              .showOnlyAssignedProjectsToProjectManagers.value = val,
        },
        {
          'title': 'Enable task editing for Employees',
          'subtitle': 'Employees can edit their own tasks.',
          'value': controller.enableTaskEditingForEmployees.value,
          'onChanged': (bool val) =>
              controller.enableTaskEditingForEmployees.value = val,
        },
      ];

      return Container(
        width: double.infinity,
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
            // Header: Privacy settings & subtitle
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppString.privacySettingsTab,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    AppString.privacySettingsSub,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColor.getSubtitleTextColor(isDark),
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.5),
              height: 1,
            ),

            // Privacy Switch Items List
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: privacyItems.asMap().entries.map<Widget>((entry) {
                  final int index = entry.key;
                  final item = entry.value;

                  return Column(
                    children: [
                      if (index > 0)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Divider(
                            color: AppColor.getInputBorderColor(isDark)
                                .withValues(alpha: 0.4),
                            height: 1,
                          ),
                        ),
                      _buildPrivacySwitchRow(
                        title: item['title'],
                        subtitle: item['subtitle'],
                        value: item['value'],
                        onChanged: item['onChanged'],
                        isDark: isDark,
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildPrivacySwitchRow({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool isDark,
  }) {
    return Row(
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
                    size: 14,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                  color: AppColor.getSubtitleTextColor(isDark),
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        CommonSwitch(
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
