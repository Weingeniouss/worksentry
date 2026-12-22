// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/attendance/attendance_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class SearchAndFilterBar extends StatelessWidget {
  const SearchAndFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    final AttendanceController controller = Get.find<AttendanceController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // On Time Status & Filter Link Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppString.onTimeStatus,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColor.successGreen : AppColor.greenText,
                ),
              ),
              GestureDetector(
                onTap: controller.onFilterByStatus,
                child: const Text(
                  AppString.filterByStatus,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColor.linkBlue,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Search Field & Refresh / Export Action Row (Scrollable to prevent overflow)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                SizedBox(
                  width: 170,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColor.getInputFillColor(isDark),
                      borderRadius: BorderRadius.circular(14),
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
                    child: TextField(
                      controller: controller.searchController,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search members',
                        hintStyle: TextStyle(
                          fontSize: 14,
                          color: AppColor.getInputHintColor(isDark),
                        ),
                        prefixIcon: Icon(
                          AppIcon.search,
                          color: AppColor.getInputHintColor(isDark),
                          size: 20,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: controller.onRefresh,
                  icon: Icon(
                    Icons.refresh_rounded,
                    size: 16,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                  label: Text(
                    'Refresh',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                    side: BorderSide(color: AppColor.getInputBorderColor(isDark)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                OutlinedButton.icon(
                  onPressed: controller.onExport,
                  icon: Icon(
                    AppIcon.fileDownload,
                    size: 16,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                  label: Text(
                    'Export',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                    side: BorderSide(color: AppColor.getInputBorderColor(isDark)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Dropdown Filter Controls (All members, All projects, All teams, All status)
          Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Obx(
                      () => CommonDropdownField(
                        label: '',
                        valueText: controller.selectedMember.value,
                        hintText: 'All members',
                        items: controller.membersListOptions,
                        onItemSelected: controller.selectMember,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Obx(
                      () => CommonDropdownField(
                        label: '',
                        valueText: controller.selectedProject.value,
                        hintText: 'All projects',
                        items: controller.projectsListOptions,
                        onItemSelected: controller.selectProject,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Obx(
                      () => CommonDropdownField(
                        label: '',
                        valueText: controller.selectedTeam.value,
                        hintText: 'All teams',
                        items: controller.teamsListOptions,
                        onItemSelected: controller.selectTeam,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Obx(
                      () => CommonDropdownField(
                        label: '',
                        valueText: controller.selectedStatus.value,
                        hintText: 'All',
                        items: controller.statusListOptions,
                        onItemSelected: controller.selectStatus,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Date Selector Row & Today Button
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.getCardColor(isDark),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColor.getInputBorderColor(isDark),
                          width: 1.0,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: controller.previousDay,
                            icon: Icon(
                              AppIcon.chevronLeft,
                              size: 18,
                              color: AppColor.getSubtitleTextColor(isDark),
                            ),
                            constraints: const BoxConstraints(),
                            padding: EdgeInsets.zero,
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: controller.openDatePickerModal,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    AppIcon.calendarMonth,
                                    size: 15,
                                    color: AppColor.getSubtitleTextColor(isDark),
                                  ),
                                  const SizedBox(width: 4),
                                  Flexible(
                                    child: Obx(
                                      () => Text(
                                        controller.selectedDate.value,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: AppColor.getTitleTextColor(isDark),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: controller.nextDay,
                            icon: Icon(
                              AppIcon.chevronRight,
                              size: 18,
                              color: AppColor.getSubtitleTextColor(isDark),
                            ),
                            constraints: const BoxConstraints(),
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: controller.onTodayTap,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      side: BorderSide(
                        color: AppColor.getInputBorderColor(isDark),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      'Today',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
    });
  }
}
