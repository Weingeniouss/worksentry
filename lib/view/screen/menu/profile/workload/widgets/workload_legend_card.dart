// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class WorkloadLegendCard extends StatelessWidget {
  const WorkloadLegendCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    final List<Map<String, dynamic>> legendItems = [
      {
        'label': AppString.noCapacityLegend,
        'color': const Color(0xFFFAFAFA),
        'hasBorder': true,
      },
      {
        'label': AppString.under60Legend,
        'color': const Color(0xFFECEEFE),
      },
      {
        'label': AppString.range60To100Legend,
        'color': const Color(0xFFB4B5F9),
      },
      {
        'label': AppString.over100Legend,
        'color': const Color(0xFFFDE2E4),
      },
      {
        'label': AppString.notApprovedYetLegend,
        'color': const Color(0xFFE2E8F0),
      },
    ];

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          borderRadius: BorderRadius.circular(18),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppString.workloadLegendHeader,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 16,
              runSpacing: 10,
              children: legendItems.map((item) {
                final String label = item['label'];
                final Color color = item['color'];
                final bool hasBorder = item['hasBorder'] ?? false;

                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: isDark ? color.withValues(alpha: 0.8) : color,
                        borderRadius: BorderRadius.circular(3),
                        border: hasBorder
                            ? Border.all(
                                color: AppColor.getInputBorderColor(isDark),
                                width: 1.0,
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      );
    });
  }
}
