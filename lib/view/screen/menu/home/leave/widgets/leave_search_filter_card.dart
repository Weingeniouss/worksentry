// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/leave_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class LeaveSearchFilterCard extends StatelessWidget {
  const LeaveSearchFilterCard({super.key});

  @override
  Widget build(BuildContext context) {
    final LeaveController controller = Get.find<LeaveController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        padding: const EdgeInsets.all(16),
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
          children: [
            // Search Input Field
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppColor.getInputFillColor(isDark),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColor.getInputBorderColor(isDark),
                  width: 1.0,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    AppIcon.search,
                    color: AppColor.getInputHintColor(isDark),
                    size: 18,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: controller.searchController,
                      style: TextStyle(
                        fontSize: 13.5,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                      decoration: InputDecoration(
                        hintText: AppString.searchMemberTeamLeavePlaceholder,
                        hintStyle: TextStyle(
                          fontSize: 13,
                          color: AppColor.getInputHintColor(isDark),
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Dropdowns Row 1: All members | All teams
            Row(
              children: [
                Expanded(
                  child: CommonDropdownField(
                    label: '',
                    valueText: controller.selectedMemberFilter.value,
                    hintText: AppString.allMembersHint,
                    items: controller.memberOptions,
                    onItemSelected: controller.selectMemberFilter,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CommonDropdownField(
                    label: '',
                    valueText: controller.selectedTeamFilter.value,
                    hintText: AppString.allTeamsHint,
                    items: controller.teamOptions,
                    onItemSelected: controller.selectTeamFilter,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Date Range Dropdown Row 2
            CommonDropdownField(
              label: '',
              valueText: controller.selectedDateRange.value,
              hintText: AppString.selectDateRangeHintText,
              items: controller.dateRangeOptions,
              onItemSelected: controller.selectDateRange,
            ),

            const SizedBox(height: 12),

            // Controls Row 3: List | Board | Export
            Row(
              children: [
                // List & Board View Toggle
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: AppColor.getSegmentTrackColor(isDark),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      _buildViewToggleItem(
                        icon: AppIcon.tableRows,
                        label: AppString.listTab,
                        isSelected: !controller.isBoardView.value,
                        onTap: () => controller.toggleViewMode(false),
                        isDark: isDark,
                      ),
                      _buildViewToggleItem(
                        icon: AppIcon.viewColumn,
                        label: AppString.boardMode,
                        isSelected: controller.isBoardView.value,
                        onTap: () => controller.toggleViewMode(true),
                        isDark: isDark,
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // Export Button
                OutlinedButton.icon(
                  onPressed: controller.onDownloadTap,
                  icon: Icon(
                    AppIcon.fileDownload,
                    size: 16,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                  label: Text(
                    AppString.exportBtnText,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    side: BorderSide(
                      color: AppColor.getInputBorderColor(isDark),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _buildViewToggleItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark
                  ? AppColor.primaryButton
                  : AppColor.getNavActiveBgColor(isDark))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 15,
              color: isSelected
                  ? (isDark ? AppColor.white : AppColor.primaryButton)
                  : AppColor.getSubtitleTextColor(isDark),
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected
                    ? (isDark ? AppColor.white : AppColor.primaryButton)
                    : AppColor.getSubtitleTextColor(isDark),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
