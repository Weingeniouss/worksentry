// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/roles_permissions/roles_permissions_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';

class BottomSaveBar extends StatelessWidget {
  const BottomSaveBar({super.key});

  @override
  Widget build(BuildContext context) {
    final RolesPermissionsController controller =
        Get.find<RolesPermissionsController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.3)
                  : Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Legend Item 1: Changed from default
            Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColor.primaryButton,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  AppString.changedFromDefaultLegend,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),

            // Legend Item 2: Email code or privacy-dependent permission
            Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Color(0xFFD97706),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    AppString.emailCodePrivacyLegend,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            Text(
              AppString.changesReachNotice,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w400,
                color: AppColor.getInputHintColor(isDark),
              ),
            ),
            const SizedBox(height: 12),

            // Discard & Save changes Buttons Row
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: controller.onDiscard,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(
                        color: AppColor.getInputBorderColor(isDark),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      backgroundColor: AppColor.getCardColor(isDark),
                    ),
                    child: Text(
                      AppString.discardBtnText,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CommonButton(
                    text: AppString.saveChangesBtn,
                    onPressed: controller.onSaveChanges,
                    height: 46,
                    borderRadius: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
