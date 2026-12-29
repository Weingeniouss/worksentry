// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/attendance_settings/attendance_settings_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_switch.dart';

class ScheduleSettingsCard extends StatelessWidget {
  const ScheduleSettingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final AttendanceSettingsController controller =
        Get.find<AttendanceSettingsController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final selectedDays = controller.selectedWorkingDays;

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
              AppString.scheduleHeader,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AppString.scheduleSub,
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

            // Working days chips
            Text(
              AppString.workingDaysLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 10),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: controller.allDays.map((day) {
                  final bool isSelected = selectedDays.contains(day);

                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: GestureDetector(
                      onTap: () => controller.toggleWorkingDay(day),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColor.getNavActiveBgColor(isDark)
                              : AppColor.getInputFillColor(isDark),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? AppColor.primaryButton
                                : AppColor.getInputBorderColor(isDark),
                            width: 1.0,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              day,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: isSelected
                                    ? AppColor.primaryButton
                                    : AppColor.getSubtitleTextColor(isDark),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Icon(
                              isSelected
                                  ? Icons.check_box_rounded
                                  : Icons.check_box_outline_blank_rounded,
                              size: 16,
                              color: isSelected
                                  ? AppColor.primaryButton
                                  : AppColor.getInputHintColor(isDark),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 16),

            // Timing Section
            Text(
              AppString.timingHeader,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              AppString.timingSub,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppString.startTimeLabel,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.getInputFillColor(isDark),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColor.getInputBorderColor(isDark),
                            width: 1.0,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              controller.startTime.value,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColor.getTitleTextColor(isDark),
                              ),
                            ),
                            Icon(
                              Icons.access_time_rounded,
                              size: 16,
                              color: AppColor.getSubtitleTextColor(isDark),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppString.endTimeLabel,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.getInputFillColor(isDark),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColor.getInputBorderColor(isDark),
                            width: 1.0,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              controller.endTime.value,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColor.getTitleTextColor(isDark),
                              ),
                            ),
                            Icon(
                              Icons.access_time_rounded,
                              size: 16,
                              color: AppColor.getSubtitleTextColor(isDark),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Working duration slider
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppString.workingDurationLabel,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                Text(
                  '${controller.workingDurationHours.value} h',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColor.primaryButton,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),

            SliderTheme(
              data: SliderThemeData(
                activeTrackColor: AppColor.primaryButton,
                inactiveTrackColor: AppColor.getInputBorderColor(isDark),
                thumbColor: Colors.white,
                overlayColor: AppColor.primaryButton.withValues(alpha: 0.2),
                thumbShape: const RoundSliderThumbShape(
                  enabledThumbRadius: 10,
                  elevation: 2,
                ),
                trackHeight: 6,
              ),
              child: Slider(
                value: controller.workingDurationHours.value,
                min: 1,
                max: 12,
                onChanged: (val) {
                  controller.workingDurationHours.value =
                      double.parse(val.toStringAsFixed(1));
                },
              ),
            ),

            const SizedBox(height: 14),

            // Allow deviation steppers
            Text(
              AppString.allowDeviationLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppString.fromStartSub,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: AppColor.getSubtitleTextColor(isDark),
                        ),
                      ),
                      const SizedBox(height: 4),
                      _buildStepperBox(
                        valueText:
                            '00:${controller.startDeviationMinutes.value.toString().padLeft(2, '0')} min',
                        onDecrement: controller.decrementStartDeviation,
                        onIncrement: controller.incrementStartDeviation,
                        isDark: isDark,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppString.fromEndSub,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: AppColor.getSubtitleTextColor(isDark),
                        ),
                      ),
                      const SizedBox(height: 4),
                      _buildStepperBox(
                        valueText:
                            '00:${controller.endDeviationMinutes.value.toString().padLeft(2, '0')} min',
                        onDecrement: controller.decrementEndDeviation,
                        onIncrement: controller.incrementEndDeviation,
                        isDark: isDark,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 14),

            // Switch: No tracking outside working hours
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppString.noTrackingOutsideHoursLabel,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        AppString.noTrackingOutsideHoursSub,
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
                  value: controller.noTrackingOutsideWorkingHours.value,
                  onChanged: (val) =>
                      controller.noTrackingOutsideWorkingHours.value = val,
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _buildStepperBox({
    required String valueText,
    required VoidCallback onDecrement,
    required VoidCallback onIncrement,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColor.getInputFillColor(isDark),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColor.getInputBorderColor(isDark),
          width: 1.0,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: onDecrement,
            child: const Icon(
              Icons.remove_rounded,
              size: 16,
              color: AppColor.primaryButton,
            ),
          ),
          Text(
            valueText,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColor.primaryButton,
            ),
          ),
          GestureDetector(
            onTap: onIncrement,
            child: const Icon(
              Icons.add_rounded,
              size: 16,
              color: AppColor.primaryButton,
            ),
          ),
        ],
      ),
    );
  }
}
