// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/notifications/notifications_settings_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_switch.dart';

class GlobalSettingsCard extends StatelessWidget {
  const GlobalSettingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final NotificationsSettingsController controller =
        Get.find<NotificationsSettingsController>();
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
              AppString.defaultGlobalSettingsHeader,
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

            // In-app notifications switch
            _buildGlobalSwitchRow(
              title: AppString.enableInAppNotifications,
              value: controller.enableInAppNotifications.value,
              onChanged: (val) =>
                  controller.enableInAppNotifications.value = val,
              isDark: isDark,
            ),

            const SizedBox(height: 12),

            // Email notifications switch
            _buildGlobalSwitchRow(
              title: AppString.enableEmailNotifications,
              value: controller.enableEmailNotifications.value,
              onChanged: (val) =>
                  controller.enableEmailNotifications.value = val,
              isDark: isDark,
            ),

            const SizedBox(height: 18),

            // Save Primary Button
            CommonButton(
              text: AppString.saveBtnText,
              onPressed: controller.onSaveGlobalSettings,
              height: 42,
              borderRadius: 10,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildGlobalSwitchRow({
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
                    fontWeight: FontWeight.w600,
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
        CommonSwitch(
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
