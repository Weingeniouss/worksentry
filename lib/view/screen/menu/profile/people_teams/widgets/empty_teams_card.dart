// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/teams_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';

class EmptyTeamsCard extends StatelessWidget {
  const EmptyTeamsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final TeamsController controller = Get.find<TeamsController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 36.0, horizontal: 24.0),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.2)
                  : Colors.black.withValues(alpha: 0.02),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Person Icon Container
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: AppColor.getNavActiveBgColor(isDark),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                Icons.person_outline_rounded,
                size: 26,
                color: AppColor.getLabelTextColor(isDark),
              ),
            ),

            const SizedBox(height: 18),

            // No Teams Title
            Text(
              AppString.noTeamsYetTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),

            const SizedBox(height: 8),

            // Subtitle
            Text(
              AppString.noTeamsYetSub,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
                height: 1.35,
              ),
            ),

            const SizedBox(height: 20),

            // + Add Team Button inside Card
            CommonButton(
              text: AppString.addTeamBtn,
              onPressed: controller.onAddTeam,
            ),
          ],
        ),
      );
    });
  }
}
