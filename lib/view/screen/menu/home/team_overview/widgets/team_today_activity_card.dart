// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/home/team_overview_model.dart';
import 'package:worksentry/view/utils/app_color.dart';

class TeamTodayActivityCard extends StatelessWidget {
  final TodayActivityMemberModel item;

  const TeamTodayActivityCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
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
            // Member Name Header
            Text(
              item.memberName,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),

            const SizedBox(height: 14),

            // Row 1: In time & Logged
            Row(
              children: [
                Expanded(
                  child: _buildCell('In time', item.inTime, isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildCell('Logged', item.logged, isDark),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Row 2: Billable & Amount
            Row(
              children: [
                Expanded(
                  child: _buildCell('Billable', item.billable, isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildCell('Amount', item.amount, isDark),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Row 3: Productive & Non-productive
            Row(
              children: [
                Expanded(
                  child: _buildCell('Productive', item.productive, isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildCell('Non-productive', item.nonProductive, isDark),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Row 4: Inactive
            _buildCell('Inactive', item.inactive, isDark),
          ],
        ),
      );
    });
  }

  Widget _buildCell(String label, String value, bool isDark) {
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
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColor.getTitleTextColor(isDark),
          ),
        ),
      ],
    );
  }
}
