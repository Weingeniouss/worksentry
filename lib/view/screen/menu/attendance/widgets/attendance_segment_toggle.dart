// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/attendance/attendance_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class AttendanceSegmentToggle extends StatelessWidget {
  const AttendanceSegmentToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final AttendanceController controller = Get.find<AttendanceController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int selectedIndex = controller.selectedSegmentIndex.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isDark ? AppColor.darkCardBackground : const Color(0xFFEBEFF8),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Expanded(
              child: _buildSegmentButton(
                title: AppString.daily,
                isSelected: selectedIndex == 0,
                onTap: () => controller.selectSegment(0),
                isDark: isDark,
              ),
            ),
            Expanded(
              child: _buildSegmentButton(
                title: AppString.custom,
                isSelected: selectedIndex == 1,
                onTap: () => controller.selectSegment(1),
                isDark: isDark,
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildSegmentButton({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark ? AppColor.primaryButton : AppColor.white)
              : AppColor.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: isSelected && !isDark
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? (isDark ? AppColor.white : AppColor.primaryButton)
                : AppColor.getSubtitleTextColor(isDark),
          ),
        ),
      ),
    );
  }
}
