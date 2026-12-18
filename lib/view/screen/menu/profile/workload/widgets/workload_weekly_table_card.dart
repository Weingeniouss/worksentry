// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/workload/workload_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/profile/workload_model.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class WorkloadWeeklyTableCard extends StatelessWidget {
  const WorkloadWeeklyTableCard({super.key});

  @override
  Widget build(BuildContext context) {
    final WorkloadController controller = Get.find<WorkloadController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final members = controller.membersList;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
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
            // Title Header
            Text(
              AppString.weeklyWorkloadMembersHeader,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),

            const SizedBox(height: 16),

            // Table View Header & Data Rows (Horizontal Scrollable Table)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Table Header Row
                  Row(
                    children: [
                      SizedBox(
                        width: 140,
                        child: Text(
                          AppString.memberHeader,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColor.getSubtitleTextColor(isDark),
                          ),
                        ),
                      ),
                      _buildHeaderCell('Nov 23', isDark),
                      _buildHeaderCell('Nov 30', isDark),
                      _buildHeaderCell('Dec 7', isDark),
                      _buildHeaderCell('Dec 14', isDark),
                    ],
                  ),

                  const SizedBox(height: 12),
                  Divider(
                    color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.5),
                    height: 1,
                  ),
                  const SizedBox(height: 12),

                  // Member Rows
                  Column(
                    children: members.map((member) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14.0),
                        child: _buildMemberRow(member, isDark),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildHeaderCell(String text, bool isDark) {
    return SizedBox(
      width: 76,
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColor.getSubtitleTextColor(isDark),
          ),
        ),
      ),
    );
  }

  Widget _buildMemberRow(WorkloadMemberModel member, bool isDark) {
    return Row(
      children: [
        // Left Member Info Box
        SizedBox(
          width: 140,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                member.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                member.totalPercentText,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: member.isOverTotal
                      ? AppColor.errorRed
                      : AppColor.primaryButton,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                member.totalTimeText,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: AppColor.getInputHintColor(isDark),
                ),
              ),
            ],
          ),
        ),

        // 4 Weekly Tiles
        ...member.weeklyData.map((weekData) {
          return Padding(
            padding: const EdgeInsets.only(right: 6.0),
            child: _buildWeeklyTile(weekData, isDark),
          );
        }),
      ],
    );
  }

  Widget _buildWeeklyTile(WorkloadWeeklyData data, bool isDark) {
    Color bg = const Color(0xFFB4B5F9); // default 60-100%
    if (data.isOverAllocated) {
      bg = const Color(0xFFFDE2E4); // Over 100%
    } else if (data.isUnderCapacity) {
      bg = const Color(0xFFECEEFE); // Under 60%
    } else if (data.isZero || data.isNoData) {
      bg = isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);
    }

    return Container(
      width: 70,
      height: 52,
      decoration: BoxDecoration(
        color: isDark ? bg.withValues(alpha: 0.3) : bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            data.percentText,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: data.isOverAllocated
                  ? const Color(0xFF991B1B)
                  : (isDark ? AppColor.white : const Color(0xFF1E2432)),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            data.timeText,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w400,
              color: isDark ? AppColor.white.withValues(alpha: 0.8) : const Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }
}
