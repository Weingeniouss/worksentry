// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_header.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top App Bar
        const CommonHeader(title: AppString.appTitleHeader),

        SizedBox(height: Get.height * 0.025),

        // Date Subtitle
        Obx(
          () => Text(
            AppString.greetingDate,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColor.getSubtitleTextColor(themeController.isDarkMode.value),
              letterSpacing: 0.5,
            ),
          ),
        ),

        const SizedBox(height: 4),

        // Greeting Title
        Obx(
          () => Text(
            AppString.greetingTitle,
            style: TextStyle(
              fontSize: Get.width * 0.075,
              fontWeight: FontWeight.w800,
              color: AppColor.getTitleTextColor(themeController.isDarkMode.value),
              letterSpacing: -0.5,
            ),
          ),
        ),

        const SizedBox(height: 4),

        // Greeting Subtitle
        Obx(
          () => Text(
            AppString.greetingSubtitle,
            style: TextStyle(
              fontSize: 14,
              color: AppColor.getSubtitleTextColor(themeController.isDarkMode.value),
            ),
          ),
        ),
      ],
    );
  }
}
