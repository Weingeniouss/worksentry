// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/profile_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';

import 'widgets/profile_header.dart';
import 'widgets/user_profile_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.isRegistered<ProfileController>()
        ? Get.find<ProfileController>()
        : Get.put(ProfileController());
    final ThemeController themeController = Get.find<ThemeController>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top App Bar Header
            const ProfileHeader(),

            SizedBox(height: Get.height * 0.022),

            _buildProfileContent(themeController, controller),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileContent(
    ThemeController themeController,
    ProfileController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Surbhi Soni User Profile Card
        const UserProfileCard(),

        SizedBox(height: Get.height * 0.02),

        // Card 1: Password Settings Card
        _buildPasswordCard(themeController, controller),

        SizedBox(height: Get.height * 0.02),

        // Card 2: Appearance Settings Card
        _buildAppearanceCard(themeController, controller),

        SizedBox(height: Get.height * 0.02),

        // Card 3: Push Notifications Settings Card
        _buildPushNotificationsCard(themeController, controller),

        SizedBox(height: Get.height * 0.022),
      ],
    );
  }

  Widget _buildPasswordCard(
    ThemeController themeController,
    ProfileController controller,
  ) {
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
              AppString.passwordHeader,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              AppString.passwordNoticeSub,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
                height: 1.35,
              ),
            ),
            const SizedBox(height: 16),

            // Current Password Field
            _buildPasswordField(
              label: AppString.currentPasswordReq,
              hintText: AppString.enterCurrentPasswordHint,
              textController: controller.currentPasswordController,
              isObscure: !controller.showCurrentPassword.value,
              onToggleVisibility: controller.toggleCurrentPasswordVisibility,
              isDark: isDark,
            ),

            const SizedBox(height: 14),

            // New Password Field
            _buildPasswordField(
              label: AppString.newPasswordReq,
              hintText: AppString.enterNewPasswordHint,
              textController: controller.newPasswordController,
              isObscure: !controller.showNewPassword.value,
              onToggleVisibility: controller.toggleNewPasswordVisibility,
              isDark: isDark,
            ),

            const SizedBox(height: 8),

            // Password complexity subtext
            Text(
              AppString.passwordComplexityNote,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
                height: 1.3,
              ),
            ),

            const SizedBox(height: 14),

            // Confirm New Password Field
            _buildPasswordField(
              label: AppString.confirmNewPasswordReq,
              hintText: AppString.confirmNewPasswordHint,
              textController: controller.confirmPasswordController,
              isObscure: !controller.showConfirmPassword.value,
              onToggleVisibility: controller.toggleConfirmPasswordVisibility,
              isDark: isDark,
            ),

            const SizedBox(height: 20),

            // Save Changes Primary Button
            CommonButton(
              text: AppString.saveChangesBtn,
              onPressed: controller.onSaveChanges,
              height: 48,
              borderRadius: 12,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildPasswordField({
    required String label,
    required String hintText,
    required TextEditingController textController,
    required bool isObscure,
    required VoidCallback onToggleVisibility,
    required bool isDark,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColor.getTitleTextColor(isDark),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColor.getInputFillColor(isDark),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColor.getInputBorderColor(isDark),
              width: 1.0,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: textController,
                  obscureText: isObscure,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: TextStyle(
                      fontSize: 14,
                      color: AppColor.getInputHintColor(isDark),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              GestureDetector(
                onTap: onToggleVisibility,
                child: Text(
                  isObscure ? AppString.showLabel : AppString.hideLabel,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColor.primaryButton,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAppearanceCard(
    ThemeController themeController,
    ProfileController controller,
  ) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int selectedTheme = controller.selectedThemeIndex.value;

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
              AppString.appearanceHeader,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              AppString.appearanceSub,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              AppString.themeLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 10),

            // Theme Segment Toggle
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColor.getSegmentTrackColor(isDark),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _buildThemeSegment(
                      label: AppString.lightTheme,
                      isSelected: selectedTheme == 0,
                      onTap: () => controller.selectTheme(0),
                      isDark: isDark,
                    ),
                  ),
                  Expanded(
                    child: _buildThemeSegment(
                      label: AppString.darkTheme,
                      isSelected: selectedTheme == 1,
                      onTap: () => controller.selectTheme(1),
                      isDark: isDark,
                    ),
                  ),
                  Expanded(
                    child: _buildThemeSegment(
                      label: AppString.systemTheme,
                      isSelected: selectedTheme == 2,
                      onTap: () => controller.selectTheme(2),
                      isDark: isDark,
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

  Widget _buildThemeSegment({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColor.primaryButton
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? AppColor.white
                : AppColor.getSubtitleTextColor(isDark),
          ),
        ),
      ),
    );
  }

  Widget _buildPushNotificationsCard(
    ThemeController themeController,
    ProfileController controller,
  ) {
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
              AppString.pushNotificationsHeader,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              AppString.pushNotificationsSub,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppString.turnOnNotificationsLabel,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        AppString.getNotifiedSub,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColor.getSubtitleTextColor(isDark),
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(
                  () => Transform.scale(
                    scale: 0.75,
                    child: Switch(
                      value: controller.isPushNotificationsEnabled.value,
                      activeColor: AppColor.primaryButton,
                      onChanged: controller.togglePushNotifications,
                    ),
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
