// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            AppString.profileTitle,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColor.getTitleTextColor(isDark),
              letterSpacing: -0.3,
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () => Get.toNamed(AppRoutes.settings),
                icon: Icon(
                  Icons.settings_outlined,
                  color: AppColor.getTitleTextColor(isDark),
                  size: 22,
                ),
              ),
              IconButton(
                onPressed: themeController.toggleTheme,
                icon: Icon(
                  isDark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  color: AppColor.getTitleTextColor(isDark),
                  size: 22,
                ),
              ),
            ],
          ),
        ],
      );
    });
  }
}
