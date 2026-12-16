// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class FinancialSummaryCard extends StatelessWidget {
  const FinancialSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: AppColor.getNavActiveBgColor(isDark),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppString.financialSummaryTitle,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 14),

            _buildSummaryRow(AppString.totalEstimatedHours, '0.0 hrs', isDark),
            const SizedBox(height: 8),
            _buildSummaryRow(AppString.estimatedRevenue, '₹0.00', isDark),
            const SizedBox(height: 8),
            _buildSummaryRow(AppString.internalCostInr, '₹0.00', isDark),
            const SizedBox(height: 8),
            _buildSummaryRow(AppString.estimatedProfitInr, '+₹0.00', isDark),
            const SizedBox(height: 8),
            _buildSummaryRow(AppString.profitMargin, '—', isDark),

            const SizedBox(height: 14),
            Text(
              AppString.estimatesNote,
              style: TextStyle(
                fontSize: 12,
                height: 1.35,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildSummaryRow(String label, String value, bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: AppColor.getSubtitleTextColor(isDark),
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColor.getTitleTextColor(isDark),
          ),
        ),
      ],
    );
  }
}
