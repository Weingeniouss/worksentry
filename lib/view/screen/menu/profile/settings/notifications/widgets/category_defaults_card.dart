// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/notifications/notifications_settings_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class CategoryDefaultsCard extends StatelessWidget {
  const CategoryDefaultsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final NotificationsSettingsController controller =
        Get.find<NotificationsSettingsController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      final List<Map<String, dynamic>> categories = [
        {
          'icon': Icons.assignment_turned_in_outlined,
          'title': AppString.tasksTitle,
          'inAppVal': controller.tasksInApp.value,
          'emailVal': controller.tasksEmail.value,
          'onInAppChanged': (bool val) {
            controller.tasksInApp.value = val;
            controller.onCategoryToggle('Tasks', 'In-App', val);
          },
          'onEmailChanged': (bool val) {
            controller.tasksEmail.value = val;
            controller.onCategoryToggle('Tasks', 'Email', val);
          },
        },
        {
          'icon': Icons.calendar_month_outlined,
          'title': AppString.leaveRequestsLabel,
          'inAppVal': controller.leaveRequestsInApp.value,
          'emailVal': controller.leaveRequestsEmail.value,
          'onInAppChanged': (bool val) {
            controller.leaveRequestsInApp.value = val;
            controller.onCategoryToggle('Leave requests', 'In-App', val);
          },
          'onEmailChanged': (bool val) {
            controller.leaveRequestsEmail.value = val;
            controller.onCategoryToggle('Leave requests', 'Email', val);
          },
        },
        {
          'icon': Icons.access_time_rounded,
          'title': AppString.manualTimeLabel,
          'inAppVal': controller.manualTimeInApp.value,
          'emailVal': controller.manualTimeEmail.value,
          'onInAppChanged': (bool val) {
            controller.manualTimeInApp.value = val;
            controller.onCategoryToggle('Manual time', 'In-App', val);
          },
          'onEmailChanged': (bool val) {
            controller.manualTimeEmail.value = val;
            controller.onCategoryToggle('Manual time', 'Email', val);
          },
        },
        {
          'icon': Icons.timer_outlined,
          'title': AppString.idleTimeLabel,
          'inAppVal': controller.idleTimeInApp.value,
          'emailVal': controller.idleTimeEmail.value,
          'onInAppChanged': (bool val) {
            controller.idleTimeInApp.value = val;
            controller.onCategoryToggle('Idle time', 'In-App', val);
          },
          'onEmailChanged': (bool val) {
            controller.idleTimeEmail.value = val;
            controller.onCategoryToggle('Idle time', 'Email', val);
          },
        },
        {
          'icon': Icons.event_note_outlined,
          'title': AppString.timesheetsTitle,
          'inAppVal': controller.timesheetsInApp.value,
          'emailVal': controller.timesheetsEmail.value,
          'onInAppChanged': (bool val) {
            controller.timesheetsInApp.value = val;
            controller.onCategoryToggle('Timesheets', 'In-App', val);
          },
          'onEmailChanged': (bool val) {
            controller.timesheetsEmail.value = val;
            controller.onCategoryToggle('Timesheets', 'Email', val);
          },
        },
        {
          'icon': Icons.folder_open_outlined,
          'title': AppString.projectsTitle,
          'inAppVal': controller.projectsInApp.value,
          'emailVal': controller.projectsEmail.value,
          'onInAppChanged': (bool val) {
            controller.projectsInApp.value = val;
            controller.onCategoryToggle('Projects', 'In-App', val);
          },
          'onEmailChanged': (bool val) {
            controller.projectsEmail.value = val;
            controller.onCategoryToggle('Projects', 'Email', val);
          },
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
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
                height: 1.35,
              ),
            ),
            const SizedBox(height: 16),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 12),

            // Column Header Row: Notification type | In-app | Email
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

            const SizedBox(height: 12),

            // Category Items List
            Column(
              children: categories.asMap().entries.map((entry) {
                final int idx = entry.key;
                final item = entry.value;

                return Column(
                  children: [
                    if (idx > 0)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Divider(
                          color: AppColor.getInputBorderColor(isDark)
                              .withValues(alpha: 0.3),
                          height: 1,
                        ),
                      ),
                    _buildCategoryRow(
                      icon: item['icon'],
                      title: item['title'],
                      inAppVal: item['inAppVal'],
                      emailVal: item['emailVal'],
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
    required IconData icon,
    required String title,
    required bool inAppVal,
    required bool emailVal,
    required ValueChanged<bool> onInAppChanged,
    required ValueChanged<bool> onEmailChanged,
    required bool isDark,
  }) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColor.getNavActiveBgColor(isDark),
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: 18,
            color: AppColor.primaryButton,
          ),
        ),
        const SizedBox(width: 10),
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
            child: Switch(
              value: inAppVal,
              activeColor: AppColor.primaryButton,
              onChanged: onInAppChanged,
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 55,
          child: Center(
            child: Switch(
              value: emailVal,
              activeColor: AppColor.primaryButton,
              onChanged: onEmailChanged,
            ),
          ),
        ),
      ],
    );
  }
}
