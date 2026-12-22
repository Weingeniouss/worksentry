// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class WorkspaceHeader extends StatelessWidget {
  const WorkspaceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: Icon(
                      AppIcon.chevronLeft,
                      color: AppColor.getTitleTextColor(isDark),
                      size: 28,
                    ),
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.only(right: 6),
                  ),
                  Text(
                    AppString.workspaceSettings,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColor.getTitleTextColor(isDark),
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
              Text(
                AppString.appName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColor.primaryButton,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Company details and rules that apply to everyone in this workspace.',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: AppColor.getSubtitleTextColor(isDark),
              height: 1.35,
            ),
          ),
        ],
      );
    });
  }
}
