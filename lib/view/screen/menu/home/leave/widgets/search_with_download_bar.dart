// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/leave_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';

class SearchWithDownloadBar extends StatelessWidget {
  final String hintText;

  const SearchWithDownloadBar({
    super.key,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    final LeaveController controller = Get.find<LeaveController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        decoration: BoxDecoration(
          color: AppColor.getInputFillColor(isDark),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.2)
                  : Colors.black.withValues(alpha: 0.02),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          controller: controller.searchController,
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
            prefixIcon: Icon(
              Icons.search_rounded,
              color: AppColor.getInputHintColor(isDark),
              size: 22,
            ),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.tune_rounded,
                    color: AppColor.getLabelTextColor(isDark),
                    size: 20,
                  ),
                  onPressed: controller.onFilterTap,
                ),
                IconButton(
                  icon: Icon(
                    Icons.south_rounded,
                    color: AppColor.getLabelTextColor(isDark),
                    size: 20,
                  ),
                  onPressed: controller.onDownloadTap,
                ),
              ],
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      );
    });
  }
}
