// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class ProjectsMetricSummaryCard extends StatelessWidget {
  const ProjectsMetricSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    final List<Map<String, dynamic>> metrics = [
      {
        'label': AppString.totalProjectsLabel,
        'value': '57',
        'icon': AppIcon.layers,
      },
      {
        'label': AppString.revenueBudgetInrLabel,
        'value': '₹0',
        'icon': AppIcon.showChart,
      },
      {
        'label': AppString.internalCostInrLabel,
        'value': '₹5.2 L',
        'icon': AppIcon.attachMoney,
      },
      {
        'label': AppString.estProfitInrLabel,
        'value': '₹1.6 Cr',
        'icon': AppIcon.accessTime,
        'valueColor': AppColor.successGreen,
      },
      {
        'label': AppString.needsAttentionLabel,
        'value': '0',
        'icon': AppIcon.warningAmber,
      },
    ];

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: metrics.map<Widget>((item) {
            final String label = item['label'];
            final String value = item['value'];
            final IconData icon = item['icon'];
            final Color? valueColor = item['valueColor'];

            return Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: SizedBox(
                width: 155,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColor.getCardColor(isDark),
                    borderRadius: BorderRadius.circular(16),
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Icon(
                                  icon,
                                  size: 15,
                                  color: AppColor.getSubtitleTextColor(isDark),
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                    label,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: AppColor.getSubtitleTextColor(isDark),
                                      height: 1.2,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            AppIcon.infoOutline,
                            size: 14,
                            color: AppColor.getInputHintColor(isDark),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        value,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: valueColor ?? AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      );
    });
  }
}
