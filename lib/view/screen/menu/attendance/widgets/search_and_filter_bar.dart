// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/attendance/attendance_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class SearchAndFilterBar extends StatelessWidget {
  const SearchAndFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    final AttendanceController controller = Get.find<AttendanceController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Column(
        children: [
          // On Time Status & Filter Link Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppString.onTimeStatus,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColor.successGreen : AppColor.greenText,
                ),
              ),
              GestureDetector(
                onTap: controller.onFilterByStatus,
                child: const Text(
                  AppString.filterByStatus,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColor.linkBlue,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Search & Filter TextField Bar
          Container(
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
                hintText: AppString.searchMemberHint,
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: AppColor.getInputHintColor(isDark),
                ),
                prefixIcon: Icon(
                  AppIcon.search,
                  color: AppColor.getInputHintColor(isDark),
                  size: 22,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    AppIcon.tune,
                    color: AppColor.getLabelTextColor(isDark),
                    size: 20,
                  ),
                  onPressed: controller.onFilterByStatus,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
