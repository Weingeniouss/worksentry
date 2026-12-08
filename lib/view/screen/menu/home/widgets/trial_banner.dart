// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class TrialBannerCard extends StatelessWidget {
  const TrialBannerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18.0),
        decoration: BoxDecoration(
          color: AppColor.getTrialBgColor(isDark),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColor.warningOrange.withValues(alpha: 0.2),
            width: 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppString.trialBannerTitle,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTrialTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              AppString.trialBannerSub,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: isDark ? AppColor.darkSubtitleText : AppColor.trialText,
              ),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: controller.onUpgradeNow,
              child: const Text(
                AppString.upgradeNow,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColor.primaryButton,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
