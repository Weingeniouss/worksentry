// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/tracker_settings/tracker_settings_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class PopupAlertsCard extends StatelessWidget {
  const PopupAlertsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final TrackerSettingsController controller =
        Get.find<TrackerSettingsController>();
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
              AppString.popupAlertsHeader,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AppString.popupAlertsSub,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 16),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 14),

            // Row 1: Using non-productive apps & websites
            _buildAlertSwitchRow(
              title: AppString.usingNonProductiveAppsLabel,
              value: controller.usingNonProductiveApps.value,
              onChanged: controller.toggleUsingNonProductiveApps,
              isDark: isDark,
            ),

            _buildDivider(isDark),

            // Row 2: Non-productive time before the alert
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    AppString.nonProductiveTimeBeforeAlertLabel,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                ),
                Container(
                  width: 90,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColor.getInputFillColor(isDark),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppColor.getInputBorderColor(isDark),
                      width: 1.0,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller.nonProductiveTimeController,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColor.getTitleTextColor(isDark),
                          ),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                      Text(
                        'min',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: AppColor.getInputHintColor(isDark),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            _buildDivider(isDark),

            // Row 3: Late from the schedule time
            _buildAlertSwitchWithCheckboxRow(
              title: AppString.lateFromScheduleTimeLabel,
              value: controller.lateFromScheduleTime.value,
              onChanged: controller.toggleLateFromScheduleTime,
              isRequireReasonChecked: controller.lateFromScheduleTimeRequireReason.value,
              onRequireReasonChanged: (val) =>
                  controller.lateFromScheduleTimeRequireReason.value = val ?? false,
              isDark: isDark,
            ),

            _buildDivider(isDark),

            // Row 4: Turned off earlier than the schedule time
            _buildAlertSwitchWithCheckboxRow(
              title: AppString.turnedOffEarlierThanScheduleTimeLabel,
              value: controller.turnedOffEarlierThanScheduleTime.value,
              onChanged: controller.toggleTurnedOffEarlierThanScheduleTime,
              isRequireReasonChecked: controller.turnedOffEarlierRequireReason.value,
              onRequireReasonChanged: (val) =>
                  controller.turnedOffEarlierRequireReason.value = val ?? false,
              isDark: isDark,
            ),

            _buildDivider(isDark),

            // Row 5: Tracker was idle
            _buildAlertSwitchWithCheckboxRow(
              title: AppString.trackerWasIdleLabel,
              subtitle: AppString.trackerWasIdleSub,
              value: controller.trackerWasIdle.value,
              onChanged: controller.toggleTrackerWasIdle,
              isRequireReasonChecked: controller.trackerWasIdleRequireReason.value,
              onRequireReasonChanged: (val) =>
                  controller.trackerWasIdleRequireReason.value = val ?? false,
              isDark: isDark,
            ),

            _buildDivider(isDark),

            // Row 6: Activity low for the max hours
            _buildAlertSwitchRow(
              title: AppString.activityLowForMaxHoursLabel,
              value: controller.activityLowForMaxHours.value,
              onChanged: controller.toggleActivityLowForMaxHours,
              isDark: isDark,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildAlertSwitchRow({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool isDark,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColor.getTitleTextColor(isDark),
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
        ),
        const SizedBox(width: 8),
        Switch(
          value: value,
          activeColor: AppColor.primaryButton,
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildAlertSwitchWithCheckboxRow({
    required String title,
    String? subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool isRequireReasonChecked,
    required ValueChanged<bool?> onRequireReasonChanged,
    required bool isDark,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        height: 1.3,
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
        const SizedBox(height: 6),
        Row(
          children: [
            SizedBox(
              width: 22,
              height: 22,
              child: Checkbox(
                value: isRequireReasonChecked,
                activeColor: AppColor.primaryButton,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                onChanged: onRequireReasonChanged,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              AppString.requireAReasonCheckbox,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
          ],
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
