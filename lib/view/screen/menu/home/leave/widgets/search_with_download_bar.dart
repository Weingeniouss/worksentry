// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/leave_controller.dart';
import 'package:worksentry/controller/ui/reports/tracked_hours_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';

class SearchWithDownloadBar extends StatelessWidget {
  final String hintText;
  final TextEditingController? searchController;
  final VoidCallback? onFilterTap;
  final VoidCallback? onDownloadTap;

  const SearchWithDownloadBar({
    super.key,
    required this.hintText,
    this.searchController,
    this.onFilterTap,
    this.onDownloadTap,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    final TextEditingController activeSearchController = searchController ??
        (Get.isRegistered<LeaveController>()
            ? Get.find<LeaveController>().searchController
            : (Get.isRegistered<TrackedHoursController>()
                ? Get.find<TrackedHoursController>().searchController
                : TextEditingController()));

    final VoidCallback activeFilterTap = onFilterTap ??
        () {
          if (Get.isRegistered<LeaveController>()) {
            Get.find<LeaveController>().onFilterTap();
          } else if (Get.isRegistered<TrackedHoursController>()) {
            Get.find<TrackedHoursController>().onFilterTap();
          }
        };

    final VoidCallback activeDownloadTap = onDownloadTap ??
        () {
          if (Get.isRegistered<LeaveController>()) {
            Get.find<LeaveController>().onDownloadTap();
          } else if (Get.isRegistered<TrackedHoursController>()) {
            Get.find<TrackedHoursController>().onDownloadTap();
          }
        };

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
          controller: activeSearchController,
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
              AppIcon.search,
              color: AppColor.getInputHintColor(isDark),
              size: 22,
            ),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    AppIcon.tune,
                    color: AppColor.getLabelTextColor(isDark),
                    size: 20,
                  ),
                  onPressed: activeFilterTap,
                ),
                IconButton(
                  icon: Icon(
                    AppIcon.download,
                    color: AppColor.getLabelTextColor(isDark),
                    size: 20,
                  ),
                  onPressed: activeDownloadTap,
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
