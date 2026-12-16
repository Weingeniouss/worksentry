// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class AddDesignationHeader extends StatelessWidget {
  const AddDesignationHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Row(
        children: [
          IconButton(
            onPressed: () => Get.back(),
            icon: Icon(
              Icons.chevron_left_rounded,
              color: AppColor.getTitleTextColor(isDark),
              size: 28,
            ),
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.only(right: 12),
          ),
          Text(
            AppString.addDesignationTitle,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColor.getTitleTextColor(isDark),
              letterSpacing: -0.3,
            ),
          ),
        ],
      );
    });
  }
}
