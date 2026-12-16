// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/profile_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_padding.dart';

import 'widgets/billing_info_card.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_option_card.dart';
import 'widgets/user_profile_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.isRegistered<ProfileController>()
        ? Get.find<ProfileController>()
        : Get.put(ProfileController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonPadding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top App Bar Header
            const ProfileHeader(),

            const SizedBox(height: 20),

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
        // Surbhi Soni Profile Card
        const UserProfileCard(),

        const SizedBox(height: 24),

        // Workspace Section Header
        Obx(
          () => Text(
            AppString.workspaceHeader,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColor.getTitleTextColor(
                themeController.isDarkMode.value,
              ),
            ),
          ),
        ),

        const SizedBox(height: 14),

        // Workspace Options Cards
        Obx(() {
          return Column(
            children: controller.workspaceOptions.map<Widget>((option) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ProfileOptionCard(
                  option: option,
                  onTap: () => controller.onOptionTap(option),
                ),
              );
            }).toList(),
          );
        }),

        const SizedBox(height: 12),

        // Administration Section Header
        Obx(
          () => Text(
            AppString.administrationHeader,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColor.getTitleTextColor(
                themeController.isDarkMode.value,
              ),
            ),
          ),
        ),

        const SizedBox(height: 14),

        // Administration Options Cards
        Obx(() {
          return Column(
            children: controller.administrationOptions.map<Widget>((option) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ProfileOptionCard(
                  option: option,
                  onTap: () => controller.onOptionTap(option),
                ),
              );
            }).toList(),
          );
        }),

        const SizedBox(height: 8),

        // Next Billing Date Card
        const BillingInfoCard(),

        const SizedBox(height: 16),
      ],
    );
  }
}
