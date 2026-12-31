// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/leave_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';

class LeaveStatusSegmentBar extends StatelessWidget {
  const LeaveStatusSegmentBar({super.key});

  @override
  Widget build(BuildContext context) {
    final LeaveController controller = Get.find<LeaveController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int selectedSegment = controller.selectedSegmentIndex.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: _buildStatusSegment(
                label: 'Pending',
                isSelected: selectedSegment == 0,
                selectedBg: const Color(0xFFFEF3C7),
                selectedText: const Color(0xFFD97706),
                onTap: () => controller.selectSegment(0),
                isDark: isDark,
              ),
            ),
            Expanded(
              child: _buildStatusSegment(
                label: 'Approved',
                isSelected: selectedSegment == 1,
                selectedBg: const Color(0xFFDCFCE7),
                selectedText: const Color(0xFF16A34A),
                onTap: () => controller.selectSegment(1),
                isDark: isDark,
              ),
            ),
            Expanded(
              child: _buildStatusSegment(
                label: 'Rejected',
                isSelected: selectedSegment == 2,
                selectedBg: const Color(0xFFFEE2E2),
                selectedText: const Color(0xFFDC2626),
                onTap: () => controller.selectSegment(2),
                isDark: isDark,
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildStatusSegment({
    required String label,
    required bool isSelected,
    required Color selectedBg,
    required Color selectedText,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? selectedBg : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            color: isSelected
                ? selectedText
                : AppColor.getSubtitleTextColor(isDark),
          ),
        ),
      ),
    );
  }
}
