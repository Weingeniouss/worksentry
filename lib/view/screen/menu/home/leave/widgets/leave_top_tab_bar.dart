// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/leave_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class LeaveTopTabBar extends StatelessWidget {
  const LeaveTopTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    final LeaveController controller = Get.find<LeaveController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int selectedIndex = controller.topTabNavIndex.value;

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
              child: _buildTabItem(
                title: AppString.leaveTitle,
                isSelected: selectedIndex == 0,
                onTap: () => controller.selectTopTab(0),
                isDark: isDark,
              ),
            ),
            Expanded(
              child: _buildTabItem(
                title: AppString.overtimeTab,
                isSelected: selectedIndex == 1,
                onTap: () => controller.selectTopTab(1),
                isDark: isDark,
              ),
            ),
            Expanded(
              child: _buildTabItem(
                title: AppString.workedDaysOffTab,
                isSelected: selectedIndex == 2,
                onTap: () => controller.selectTopTab(2),
                isDark: isDark,
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildTabItem({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.primaryButton : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? AppColor.white
                : AppColor.getSubtitleTextColor(isDark),
          ),
        ),
      ),
    );
  }
}
