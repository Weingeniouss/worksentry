// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/login_activities_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/login_activities_header.dart';
import 'widgets/login_activity_card.dart';
import 'widgets/login_pagination_card.dart';
import 'widgets/member_multi_select_sheet.dart';

class LoginActivitiesScreen extends StatelessWidget {
  const LoginActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginActivitiesController controller =
        Get.isRegistered<LoginActivitiesController>()
            ? Get.find<LoginActivitiesController>()
            : Get.put(LoginActivitiesController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const LoginActivitiesHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildLoginContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildLoginContent(
    ThemeController themeController,
    LoginActivitiesController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Field & Action Row (Refresh & Export)
          _buildSearchAndActionsRow(themeController, controller),

          const SizedBox(height: 12),

          // Filter Controls Row (Member, Department, Date Selector)
          _buildFilterControlsRow(themeController, controller),

          const SizedBox(height: 16),

          // Table Headers Bar
          _buildTableHeadersBar(themeController),

          const SizedBox(height: 14),

          // Login Activity Cards List
          Obx(() {
            final items = controller.filteredActivities;
            return Column(
              children: items.map<Widget>((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: LoginActivityCard(item: item),
                );
              }).toList(),
            );
          }),

          const SizedBox(height: 6),

          // Pagination Card at Bottom
          const LoginPaginationCard(),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildSearchAndActionsRow(
    ThemeController themeController,
    LoginActivitiesController controller,
  ) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return SingleChildScrollView(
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
                    hintText: 'Search members, IPs or place',
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: AppColor.getInputHintColor(isDark),
                    ),
                    prefixIcon: Icon(
                      AppIcon.search,
                      color: AppColor.getInputHintColor(isDark),
                      size: 18,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: () {
                controller.activitiesList.assignAll(
                  controller.activitiesList,
                );
              },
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
      );
    });
  }

  Widget _buildFilterControlsRow(
    ThemeController themeController,
    LoginActivitiesController controller,
  ) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Obx(
                () => CommonDropdownField(
                  label: '',
                  valueText: controller.selectedMemberText.value,
                  hintText: 'All members',
                  onTap: () {
                    Get.bottomSheet(
                      const MemberMultiSelectSheet(),
                      isScrollControlled: true,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Obx(
                () => CommonDropdownField(
                  label: '',
                  valueText: controller.selectedDepartment.value,
                  hintText: 'All departments',
                  items: controller.departmentsListOptions,
                  onItemSelected: controller.selectDepartment,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        // Date Selector Container Bar
        GestureDetector(
          onTap: controller.openDatePickerModal,
          child: Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppColor.getCardColor(isDark),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColor.getInputBorderColor(isDark),
                  width: 1.0,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    AppIcon.calendarMonth,
                    size: 18,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    controller.selectedDate.value,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildTableHeadersBar(ThemeController themeController) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppColor.getSegmentTrackColor(isDark),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: _buildHeaderTitle('Member ↕', isDark),
            ),
            Expanded(
              flex: 2,
              child: _buildHeaderTitle('IP address ↕', isDark),
            ),
            Expanded(
              child: _buildHeaderTitle('App ⓘ', isDark),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildHeaderTitle(String title, bool isDark) {
    return Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: AppColor.getSubtitleTextColor(isDark),
      ),
    );
  }
}
