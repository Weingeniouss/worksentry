// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/notifications/notifications_settings_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_switch.dart';

class CategoryDefaultsCard extends StatelessWidget {
  const CategoryDefaultsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final NotificationsSettingsController controller =
        Get.find<NotificationsSettingsController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      final List<Map<String, dynamic>> categoryItems = [
        {
          'title': AppString.attendanceTitle,
          'inApp': controller.attendanceInApp.value,
          'email': controller.attendanceEmail.value,
          'onInAppChanged': (bool v) => controller.attendanceInApp.value = v,
          'onEmailChanged': (bool v) => controller.attendanceEmail.value = v,
        },
        {
          'title': AppString.leaveRequestsLabel,
          'inApp': controller.leaveRequestsInApp.value,
          'email': controller.leaveRequestsEmail.value,
          'onInAppChanged': (bool v) => controller.leaveRequestsInApp.value = v,
          'onEmailChanged': (bool v) => controller.leaveRequestsEmail.value = v,
        },
        {
          'title': AppString.manualTimeLabel,
          'inApp': controller.manualTimeInApp.value,
          'email': controller.manualTimeEmail.value,
          'onInAppChanged': (bool v) => controller.manualTimeInApp.value = v,
          'onEmailChanged': (bool v) => controller.manualTimeEmail.value = v,
        },
        {
          'title': AppString.idleTimeLabel,
          'inApp': controller.idleTimeInApp.value,
          'email': controller.idleTimeEmail.value,
          'onInAppChanged': (bool v) => controller.idleTimeInApp.value = v,
          'onEmailChanged': (bool v) => controller.idleTimeEmail.value = v,
        },
        {
          'title': AppString.tasksTitle,
          'inApp': controller.tasksInApp.value,
          'email': controller.tasksEmail.value,
          'onInAppChanged': (bool v) => controller.tasksInApp.value = v,
          'onEmailChanged': (bool v) => controller.tasksEmail.value = v,
        },
        {
          'title': AppString.projectsTitle,
          'inApp': controller.projectsInApp.value,
          'email': controller.projectsEmail.value,
          'onInAppChanged': (bool v) => controller.projectsInApp.value = v,
          'onEmailChanged': (bool v) => controller.projectsEmail.value = v,
        },
        {
          'title': AppString.screenshotsTitle,
          'inApp': controller.screenshotsInApp.value,
          'email': controller.screenshotsEmail.value,
          'onInAppChanged': (bool v) => controller.screenshotsInApp.value = v,
          'onEmailChanged': (bool v) => controller.screenshotsEmail.value = v,
        },
      ];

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
              AppString.categoryDefaultsHeader,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AppString.categoryDefaultsSub,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
                height: 1.35,
              ),
            ),
            const SizedBox(height: 14),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 12),

            // Table Header Row: Notification type | In-app | Email
            Row(
              children: [
                Expanded(
                  child: Text(
                    AppString.notificationTypeHeader,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                ),
                SizedBox(
                  width: 55,
                  child: Center(
                    child: Text(
                      AppString.inAppHeader,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 55,
                  child: Center(
                    child: Text(
                      AppString.emailHeader,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 10),

            // Category Rows
            Column(
              children: categoryItems.asMap().entries.map((entry) {
                final int idx = entry.key;
                final item = entry.value;

                return Column(
                  children: [
                    if (idx > 0)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Divider(
                          color: AppColor.getInputBorderColor(isDark)
                              .withValues(alpha: 0.3),
                          height: 1,
                        ),
                      ),
                    _buildCategoryRow(
                      title: item['title'],
                      inAppVal: item['inApp'],
                      emailVal: item['email'],
                      onInAppChanged: item['onInAppChanged'],
                      onEmailChanged: item['onEmailChanged'],
                      isDark: isDark,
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

  Widget _buildCategoryRow({
    required String title,
    required bool inAppVal,
    required bool emailVal,
    required ValueChanged<bool> onInAppChanged,
    required ValueChanged<bool> onEmailChanged,
    required bool isDark,
  }) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AppColor.getTitleTextColor(isDark),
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
        ),
        SizedBox(
          width: 55,
          child: Center(
            child: CommonSwitch(
              value: inAppVal,
              onChanged: onInAppChanged,
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 55,
          child: Center(
            child: CommonSwitch(
              value: emailVal,
              onChanged: onEmailChanged,
            ),
          ),
        ),
      ],
    );
  }
}
