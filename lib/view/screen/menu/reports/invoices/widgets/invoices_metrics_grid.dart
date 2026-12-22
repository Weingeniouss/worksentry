// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class InvoicesMetricsGrid extends StatelessWidget {
  const InvoicesMetricsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  value: AppString.totalTransactionsVal,
                  label: AppString.totalTransactionsLabel,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _buildMetricCard(
                  value: AppString.zeroCount,
                  label: AppString.invoicesLabel,
                  isDark: isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                  value: AppString.zeroCount,
                  label: AppString.paidLabel,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _buildMetricCard(
                  value: AppString.zeroCount,
                  label: AppString.periodEndedLabel,
                  isDark: isDark,
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildMetricCard({
    required String value,
    required String label,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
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
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColor.getTitleTextColor(isDark),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: AppColor.getSubtitleTextColor(isDark),
            ),
          ),
        ],
      ),
    );
  }
}
