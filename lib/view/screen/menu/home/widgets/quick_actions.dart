// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppString.quickActions,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColor.getTitleTextColor(isDark),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _buildActionItem(
                  assetPath: AppIcon.clock,
                  fallbackIcon: Icons.access_time_rounded,
                  label: AppString.manualTime,
                  onTap: controller.onManualTimeTap,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionItem(
                  assetPath: AppIcon.tasks,
                  fallbackIcon: Icons.assignment_turned_in_outlined,
                  label: AppString.tasks,
                  onTap: controller.onTasksTap,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionItem(
                  assetPath: AppIcon.attendance,
                  fallbackIcon: Icons.calendar_month_outlined,
                  label: AppString.leave,
                  onTap: controller.onLeaveTap,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionItem(
                  assetPath: AppIcon.reports,
                  fallbackIcon: Icons.bar_chart_rounded,
                  label: AppString.reports,
                  onTap: controller.onReportsTap,
                  isDark: isDark,
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildActionItem({
    required String assetPath,
    required IconData fallbackIcon,
    required String label,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    final Color iconColor = AppColor.getLabelTextColor(isDark);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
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
        child: Column(
          children: [
            Image.asset(
              assetPath,
              width: 26,
              height: 26,
              color: iconColor,
              colorBlendMode: BlendMode.srcIn,
              errorBuilder: (context, error, stackTrace) => Icon(
                fallbackIcon,
                size: 26,
                color: iconColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColor.getTitleTextColor(isDark),
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
