// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/splash/widgets/worksentry_logo.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class HeaderLogoBar extends StatelessWidget {
  const HeaderLogoBar({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const WorkSentryLogo(size: 32),
            const SizedBox(width: 10),
            Obx(
              () => Text(
                AppString.appName,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColor.getTitleTextColor(themeController.isDarkMode.value),
                  letterSpacing: -0.3,
                ),
              ),
            ),
          ],
        ),

        // Light / Dark Mode Toggle Button
        Obx(
          () => IconButton(
            onPressed: themeController.toggleTheme,
            icon: Icon(
              themeController.isDarkMode.value
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
              color: AppColor.getTitleTextColor(themeController.isDarkMode.value),
              size: 22,
            ),
            tooltip: themeController.isDarkMode.value
                ? 'Switch to Light Mode'
                : 'Switch to Dark Mode',
          ),
        ),
      ],
    );
  }
}
