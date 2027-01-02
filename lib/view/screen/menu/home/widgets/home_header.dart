// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/api/credential/login_api_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_header.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();
    final LoginApiController loginApiController = LoginApiController.instance;

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final user = loginApiController.currentUser.value;

      final String userName =
          (user?.name != null && user!.name!.trim().isNotEmpty)
          ? user.name!.trim()
          : 'Surbhi Soni';
      final String userRole =
          (user?.role != null && user!.role!.trim().isNotEmpty)
          ? user.role!.trim()
          : 'Admin';
      final String initials = _getInitials(userName);

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top App Bar Header with user profile initials
          CommonHeader(
            title: AppString.appTitleHeader,
            profileInitials: initials,
          ),

          SizedBox(height: Get.height * 0.025),

          // Date Subtitle
          Text(
            AppString.greetingDate,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColor.getSubtitleTextColor(isDark),
              letterSpacing: 0.5,
            ),
          ),

          const SizedBox(height: 6),

          // Greeting Title & Dynamic Role Badge Row ("Admin")
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  'Hello, $userName',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: Get.width * 0.07,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Role Badge ("Admin")
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColor.primaryButton.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColor.primaryButton.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.admin_panel_settings_rounded,
                      size: 14,
                      color: AppColor.primaryButton,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      userRole,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColor.primaryButton,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          // Greeting Subtitle
          Text(
            AppString.greetingSubtitle,
            style: TextStyle(
              fontSize: 14,
              color: AppColor.getSubtitleTextColor(isDark),
            ),
          ),
        ],
      );
    });
  }

  String _getInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2 && parts[0].isNotEmpty && parts[1].isNotEmpty) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    } else if (parts.isNotEmpty && parts[0].isNotEmpty) {
      return parts[0][0].toUpperCase();
    }
    return 'SS';
  }
}
