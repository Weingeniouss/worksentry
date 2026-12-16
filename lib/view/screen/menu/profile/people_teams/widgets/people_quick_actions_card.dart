// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/people_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class PeopleQuickActionsCard extends StatelessWidget {
  const PeopleQuickActionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final PeopleController controller = Get.find<PeopleController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: controller.onInviteByEmail,
              child: const Text(
                AppString.inviteByEmailLink,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColor.primaryButton,
                ),
              ),
            ),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: controller.onAddWithFullDetails,
              child: const Text(
                AppString.addWithFullDetailsLink,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColor.primaryButton,
                ),
              ),
            ),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: controller.onBulkInviteFromFile,
              child: const Text(
                AppString.bulkInviteFromFileLink,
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
