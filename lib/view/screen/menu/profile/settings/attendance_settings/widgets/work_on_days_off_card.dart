// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/attendance_settings/attendance_settings_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class WorkOnDaysOffCard extends StatelessWidget {
  const WorkOnDaysOffCard({super.key});

  @override
  Widget build(BuildContext context) {
    final AttendanceSettingsController controller =
        Get.find<AttendanceSettingsController>();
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
            Text(
              AppString.workOnDaysOffHeader,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AppString.workOnDaysOffSub,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
                height: 1.35,
              ),
            ),
            const SizedBox(height: 16),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 14),

            // Dropdown 1: What happens
            Text(
              AppString.whatHappensLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            CommonDropdownField(
              label: '',
              valueText: controller.workOnDaysOffAction.value,
              hintText: 'Select option',
              items: controller.actionOptions,
              onItemSelected: (val) => controller.workOnDaysOffAction.value = val,
            ),

            const SizedBox(height: 14),

            // Dropdown 2: Full day after
            Text(
              AppString.fullDayAfterLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            CommonDropdownField(
              label: '',
              valueText: controller.fullDayAfter.value,
              hintText: 'Select option',
              items: controller.fullDayOptions,
              onItemSelected: (val) => controller.fullDayAfter.value = val,
            ),

            const SizedBox(height: 14),

            // Dropdown 3: Half day after
            Text(
              AppString.halfDayAfterLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            CommonDropdownField(
              label: '',
              valueText: controller.halfDayAfter.value,
              hintText: 'Select option',
              items: controller.halfDayOptions,
              onItemSelected: (val) => controller.halfDayAfter.value = val,
            ),

            const SizedBox(height: 14),

            // Checkbox: Needs approval
            Row(
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Checkbox(
                    value: controller.workOnDaysOffNeedsApproval.value,
                    activeColor: AppColor.primaryButton,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    onChanged: (val) =>
                        controller.workOnDaysOffNeedsApproval.value =
                            val ?? false,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    AppString.needsApprovalDaysOffCheckbox,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
