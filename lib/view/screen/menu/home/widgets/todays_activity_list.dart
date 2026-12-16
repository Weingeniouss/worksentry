// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class TodaysActivityList extends StatelessWidget {
  const TodaysActivityList({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title & View All Link
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppString.todaysActivity,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
              GestureDetector(
                onTap: controller.onTeamOverviewTap,
                child: const Text(
                  AppString.viewAll,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColor.linkBlue,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Kuldeep Singh Card
          _buildActivityCard(
            title: 'Kuldeep Singh',
            subtitle: 'In 09:59 · 1h 22m logged · 88% productive',
            assetPath: AppIcon.profile,
            fallbackIcon: Icons.person_outline_rounded,
            isDark: isDark,
            onTap: controller.onTeamOverviewTap,
          ),

          const SizedBox(height: 12),

          // Mahesh Vadecha Card
          _buildActivityCard(
            title: 'Mahesh Vadecha',
            subtitle: 'In 09:59 · 1h 21m logged · 76% productive',
            assetPath: AppIcon.profile,
            fallbackIcon: Icons.person_outline_rounded,
            isDark: isDark,
            onTap: controller.onTeamOverviewTap,
          ),

          const SizedBox(height: 12),

          // Team Overview Card
          _buildActivityCard(
            title: 'Team overview',
            subtitle: 'Billing, trends, projects and all team activity',
            assetPath: AppIcon.reports,
            fallbackIcon: Icons.bar_chart_rounded,
            isDark: isDark,
            onTap: controller.onTeamOverviewTap,
          ),
        ],
      );
    });
  }

  Widget _buildActivityCard({
    required String title,
    required String subtitle,
    required String assetPath,
    required IconData fallbackIcon,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    final Color iconColor = AppColor.getSubtitleTextColor(isDark);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
        child: Row(
          children: [
            Image.asset(
              assetPath,
              width: 24,
              height: 24,
              color: iconColor,
              colorBlendMode: BlendMode.srcIn,
              errorBuilder: (context, error, stackTrace) => Icon(
                fallbackIcon,
                size: 24,
                color: iconColor,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: AppColor.getInputHintColor(isDark),
            ),
          ],
        ),
      ),
    );
  }
}
