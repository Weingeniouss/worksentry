// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/attendance_settings/attendance_settings_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_switch.dart';

class AbsencesSandwichCard extends StatelessWidget {
  const AbsencesSandwichCard({super.key});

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
              AppString.sandwichRuleHeader,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AppString.sandwichRuleSub,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 16),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 14),

            // Switch Row: Cut weekends / holidays between absent days
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppString.cutWeekendsLabel,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        AppString.cutWeekendsSub,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColor.getSubtitleTextColor(isDark),
                        ),
                      ),
                    ],
                  ),
                ),
                CommonSwitch(
                  value: controller.cutWeekendsBetweenAbsentDays.value,
                  onChanged: (val) =>
                      controller.cutWeekendsBetweenAbsentDays.value = val,
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Dropdown 1: Applies to
            Text(
              AppString.appliesToLabelDropdown,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            CommonDropdownField(
              label: '',
              valueText: controller.sandwichAppliesTo.value,
              hintText: 'Select option',
              items: controller.appliesToOptions,
              onItemSelected: (val) => controller.sandwichAppliesTo.value = val,
            ),

            const SizedBox(height: 14),

            // Dropdown 2: Counts as absent
            Text(
              AppString.countsAsAbsentLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            CommonDropdownField(
              label: '',
              valueText: controller.countsAsAbsent.value,
              hintText: 'Select option',
              items: controller.countsAsAbsentOptions,
              onItemSelected: (val) => controller.countsAsAbsent.value = val,
            ),

            const SizedBox(height: 14),

            // Dropdown 3: When
            Text(
              AppString.whenLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            CommonDropdownField(
              label: '',
              valueText: controller.sandwichWhen.value,
              hintText: 'Select option',
              items: controller.whenOptions,
              onItemSelected: (val) => controller.sandwichWhen.value = val,
            ),
          ],
        ),
      );
    });
  }
}
