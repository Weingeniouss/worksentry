// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/home/leave_model.dart';
import 'package:worksentry/view/utils/app_color.dart';

class PendingLeaveCard extends StatelessWidget {
  final PendingLeaveModel item;
  final bool isSelected;
  final ValueChanged<bool?>? onSelectChanged;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final VoidCallback? onOptionsTap;

  const PendingLeaveCard({
    super.key,
    required this.item,
    this.isSelected = false,
    this.onSelectChanged,
    required this.onApprove,
    required this.onReject,
    this.onOptionsTap,
  });

  String _getInitials(String name) {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final String initials = _getInitials(item.memberName);
      final bool isGreenAvatar = initials == 'PD';

      return Container(
        padding: const EdgeInsets.all(16),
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
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Checkbox + Avatar + Name & Pending Badge
            Row(
              children: [
                SizedBox(
                  width: 22,
                  height: 22,
                  child: Checkbox(
                    value: isSelected,
                    activeColor: AppColor.primaryButton,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    side: BorderSide(
                      color: AppColor.getInputBorderColor(isDark),
                    ),
                    onChanged: onSelectChanged,
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isGreenAvatar
                        ? const Color(0xFFDCFCE7)
                        : const Color(0xFFF1F5F9),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    initials,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: isGreenAvatar
                          ? const Color(0xFF047857)
                          : const Color(0xFF475569),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.memberName,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEF3C7),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 5,
                                  height: 5,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFD97706),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                const Text(
                                  'Pending',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFFD97706),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 12),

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

            const SizedBox(height: 10),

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

            const SizedBox(height: 10),

            // Row 3: Note Column
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 55,
                  child: Text(
                    'Note',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    item.reasonToApply,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),
            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 12),

            // Actions Row: [✓ Approve] [✕ Reject] [...]
            Row(
              children: [
                Expanded(
                  flex: 4,
                  child: TextButton.icon(
                    onPressed: onApprove,
                    icon: const Icon(Icons.check_rounded, size: 16),
                    label: const Text(
                      'Approve',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFFDCFCE7),
                      foregroundColor: const Color(0xFF047857),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 4,
                  child: TextButton.icon(
                    onPressed: onReject,
                    icon: const Icon(Icons.close_rounded, size: 16),
                    label: const Text(
                      'Reject',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFFFEE2E2),
                      foregroundColor: const Color(0xFFDC2626),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 40,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColor.getInputFillColor(isDark),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppColor.getInputBorderColor(isDark),
                      width: 1.0,
                    ),
                  ),
                  child: IconButton(
                    onPressed: onOptionsTap,
                    icon: Icon(
                      Icons.more_horiz_rounded,
                      size: 18,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                ),
              ],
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
            fontSize: 11.5,
            fontWeight: FontWeight.w400,
            color: AppColor.getInputHintColor(isDark),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColor.getTitleTextColor(isDark),
          ),
        ),
      ],
    );
  }
}
