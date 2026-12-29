// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/timesheets_settings/timesheets_settings_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_switch.dart';

class TimesheetsRemindersCard extends StatelessWidget {
  const TimesheetsRemindersCard({super.key});

  @override
  Widget build(BuildContext context) {
    final TimesheetsSettingsController controller =
        Get.find<TimesheetsSettingsController>();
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
              AppString.remindersHeader,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              AppString.remindersSub,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 14),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 14),

            // Switch Row 1: Remind members
            _buildReminderSwitchRow(
              title: AppString.remindMembersLabel,
              subtitle: AppString.remindMembersSub,
              value: controller.remindMembers.value,
              onChanged: controller.toggleRemindMembers,
              isDark: isDark,
            ),

            _buildDivider(isDark),

            // Switch Row 2: Remind approvers
            _buildReminderSwitchRow(
              title: AppString.remindApproversLabel,
              subtitle: AppString.remindApproversSub,
              value: controller.remindApprovers.value,
              onChanged: controller.toggleRemindApprovers,
              isDark: isDark,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildReminderSwitchRow({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool isDark,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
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
          ),
        ),
        CommonSwitch(
          value: value,
          onChanged: onChanged,
        ),
      ],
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
