// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';

class CommonHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onProfileTap;
  final VoidCallback? onBackTap;
  final String notificationBadgeCount;
  final String profileInitials;
  final bool showThemeToggle;
  final bool showBackButton;

  const CommonHeader({
    super.key,
    required this.title,
    this.onNotificationTap,
    this.onProfileTap,
    this.onBackTap,
    this.notificationBadgeCount = '5',
    this.profileInitials = 'SS',
    this.showThemeToggle = false,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Section: Back Button + Responsive Title
          Expanded(
            child: Row(
              children: [
                if (showBackButton) ...[
                  IconButton(
                    onPressed: onBackTap ?? () => Get.back(),
                    icon: Icon(
                      AppIcon.chevronLeft,
                      color: AppColor.getTitleTextColor(isDark),
                      size: 28,
                    ),
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.only(right: 6),
                  ),
                ],
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColor.getTitleTextColor(isDark),
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Right Section: Theme Toggle, Notifications, Profile Circle
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Theme Toggle Button
              if (showThemeToggle)
                IconButton(
                  onPressed: themeController.toggleTheme,
                  icon: Icon(
                    isDark ? AppIcon.lightMode : AppIcon.darkMode,
                    color: AppColor.getTitleTextColor(isDark),
                    size: 22,
                  ),
                ),

              // Notification Bell Icon with Badge
              Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                    onPressed: onNotificationTap ??
                        () => Get.toNamed(AppRoutes.notifications),
                    icon: Icon(
                      AppIcon.notifications,
                      color: AppColor.getTitleTextColor(isDark),
                      size: 24,
                    ),
                  ),
                  if (notificationBadgeCount.isNotEmpty)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1.5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.errorRed,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          notificationBadgeCount,
                          style: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: AppColor.white,
                          ),
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(width: 4),

              // Circle Profile Avatar (Redirects to Profile Tab menu)
              GestureDetector(
                onTap: onProfileTap ??
                    () {
                      if (Get.isRegistered<HomeController>()) {
                        Get.find<HomeController>().changeNavIndex(4);
                      } else {
                        Get.put(HomeController()).changeNavIndex(4);
                      }
                    },
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    color: AppColor.primaryButton,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    profileInitials,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColor.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    });
  }
}
