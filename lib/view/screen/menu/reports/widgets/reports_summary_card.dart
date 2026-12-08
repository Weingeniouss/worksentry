// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/reports_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class ReportsSummaryCard extends StatelessWidget {
  const ReportsSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ReportsController controller = Get.find<ReportsController>();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22.0),
      decoration: BoxDecoration(
        color: AppColor.primaryButton,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryButton.withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            AppString.totalLoggedHoursLabel,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColor.white,
              letterSpacing: 0.8,
            ),
          ),

          const SizedBox(height: 12),

          // Main Big Value: 605h 46m
          const Text(
            AppString.totalLoggedHoursValue,
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              color: AppColor.white,
              letterSpacing: -0.5,
            ),
          ),

          const SizedBox(height: 14),

          // View Tracked Hours Link
          GestureDetector(
            onTap: controller.onViewTrackedHours,
            child: const Text(
              AppString.viewTrackedHours,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
