// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/tasks/tasks_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';

class TasksTimeFilterBar extends StatelessWidget {
  const TasksTimeFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    final TasksController controller = Get.find<TasksController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int selectedIndex = controller.selectedTimeFilterIndex.value;

      return Column(
        children: [
          // Row 1: Container with All, Today, Overdue
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: isDark ? AppColor.darkCardBackground : const Color(0xFFEBEFF8),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildFilterPill(
                    title: controller.timeFilterOptions[0], // All
                    isSelected: selectedIndex == 0,
                    onTap: () => controller.selectTimeFilter(0),
                    isDark: isDark,
                  ),
                ),
                Expanded(
                  child: _buildFilterPill(
                    title: controller.timeFilterOptions[1], // Today
                    isSelected: selectedIndex == 1,
                    onTap: () => controller.selectTimeFilter(1),
                    isDark: isDark,
                  ),
                ),
                Expanded(
                  child: _buildFilterPill(
                    title: controller.timeFilterOptions[2], // Overdue
                    isSelected: selectedIndex == 2,
                    onTap: () => controller.selectTimeFilter(2),
                    isDark: isDark,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Row 2: Tomorrow, This week
          Row(
            children: [
              Expanded(
                child: _buildFilterPillText(
                  title: controller.timeFilterOptions[3], // Tomorrow
                  isSelected: selectedIndex == 3,
                  onTap: () => controller.selectTimeFilter(3),
                  isDark: isDark,
                ),
              ),
              Expanded(
                child: _buildFilterPillText(
                  title: controller.timeFilterOptions[4], // This week
                  isSelected: selectedIndex == 4,
                  onTap: () => controller.selectTimeFilter(4),
                  isDark: isDark,
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildFilterPill({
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
        padding: const EdgeInsets.symmetric(vertical: 10),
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
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? (isDark ? AppColor.white : AppColor.primaryButton)
                : AppColor.getSubtitleTextColor(isDark),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterPillText({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Align(
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? AppColor.primaryButton
                : AppColor.getSubtitleTextColor(isDark),
          ),
        ),
      ),
    );
  }
}
