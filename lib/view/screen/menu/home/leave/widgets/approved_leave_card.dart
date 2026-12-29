// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/home/leave_model.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';

class ApprovedLeaveCard extends StatelessWidget {
  final ApprovedLeaveModel item;

  const ApprovedLeaveCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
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
            // Member Name Header & Approved Badge
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    item.memberName,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColor.approvedBadgeBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Approved',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: AppColor.successGreen,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Row 1: Leave type & Dates
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildFieldColumn('Leave type', item.leaveType, isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildFieldColumn('Dates', item.dates, isDark),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Row 2: Days & Duration
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildFieldColumn('Days', item.days, isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildFieldColumn('Duration', item.duration, isDark),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Note Column
            _buildFieldColumn('Note / Reason applied', item.note, isDark),

            const SizedBox(height: 12),

            // Reason for Leave (Why Applied)
            if (item.reasonToApply.isNotEmpty) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColor.getInputFillColor(isDark),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.5),
                    width: 1.0,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      AppIcon.infoOutline,
                      size: 15,
                      color: AppColor.primaryButton,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Reason to apply: ${item.reasonToApply}',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],

            // Approved by Section
            Text(
              'Approved by',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item.approvedBy,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildFieldColumn(String label, String value, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColor.getSubtitleTextColor(isDark),
          ),
        ),
        const SizedBox(height: 4),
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
