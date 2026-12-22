// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/workspace/workspace_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';

class WorkspaceActivityColorsCard extends StatelessWidget {
  const WorkspaceActivityColorsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final WorkspaceController controller = Get.find<WorkspaceController>();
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
              'Activity colors',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Low and high limits',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Drag the handles to set where activity turns red, amber and green.',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
                height: 1.3,
              ),
            ),
            const SizedBox(height: 16),

            // Green Slider Track Bar
            Obx(() {
              return SliderTheme(
                data: SliderThemeData(
                  activeTrackColor: const Color(0xFF2D8A68),
                  inactiveTrackColor: AppColor.getInputBorderColor(isDark),
                  thumbColor: Colors.white,
                  overlayColor: const Color(0xFF2D8A68).withValues(alpha: 0.2),
                  thumbShape: const RoundSliderThumbShape(
                    enabledThumbRadius: 10,
                    elevation: 2,
                  ),
                  trackHeight: 6,
                ),
                child: Slider(
                  value: controller.activityRange.value.start,
                  min: 0,
                  max: 100,
                  onChanged: (val) {
                    controller.updateActivityRange(RangeValues(val, 100));
                  },
                ),
              );
            }),

            // Slider Labels 0%, 50%, 100%
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '0%',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                ),
                Text(
                  '50%',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                ),
                Text(
                  '100%',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Legend Items
            _buildLegendItem(
              dotColor: AppColor.nonProductiveRed,
              label: 'Low: below 0%',
              isDark: isDark,
            ),
            const SizedBox(height: 10),
            _buildLegendItem(
              dotColor: AppColor.inactiveAmber,
              label: 'Medium: 0–0%',
              isDark: isDark,
            ),
            const SizedBox(height: 10),
            _buildLegendItem(
              dotColor: AppColor.productiveGreen,
              label: 'High: above 0%',
              isDark: isDark,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildLegendItem({
    required Color dotColor,
    required String label,
    required bool isDark,
  }) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppColor.getTitleTextColor(isDark),
          ),
        ),
      ],
    );
  }
}
