// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/real_time_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class RealTimeFilterCard extends StatelessWidget {
  const RealTimeFilterCard({super.key});

  @override
  Widget build(BuildContext context) {
    final RealTimeController controller = Get.find<RealTimeController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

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
          children: [
            // Search Input Field
            Container(
              decoration: BoxDecoration(
                color: AppColor.getInputFillColor(isDark),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColor.getInputBorderColor(isDark),
                  width: 1.0,
                ),
              ),
              child: TextField(
                controller: controller.searchController,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColor.getTitleTextColor(isDark),
                ),
                decoration: InputDecoration(
                  hintText: AppString.searchMembersProjectsTasksHint,
                  hintStyle: TextStyle(
                    fontSize: 13,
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

            const SizedBox(height: 12),

            // Dropdown Row 1 (Statuses & Projects)
            Row(
              children: [
                Expanded(
                  child: Obx(
                    () => CommonDropdownField(
                      label: '',
                      valueText: controller.selectedStatus.value,
                      hintText: AppString.allStatusesHint,
                      items: controller.statusOptions,
                      onItemSelected: controller.selectStatus,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Obx(
                    () => CommonDropdownField(
                      label: '',
                      valueText: controller.selectedProject.value,
                      hintText: 'All projects',
                      items: controller.projectOptions,
                      onItemSelected: controller.selectProject,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Dropdown Row 2 (Apps & Members)
            Row(
              children: [
                Expanded(
                  child: Obx(
                    () => CommonDropdownField(
                      label: '',
                      valueText: controller.selectedApp.value,
                      hintText: AppString.allAppsHint,
                      items: controller.appOptions,
                      onItemSelected: controller.selectApp,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Obx(
                    () => CommonDropdownField(
                      label: '',
                      valueText: controller.selectedMember.value,
                      hintText: 'All members',
                      items: controller.memberOptions,
                      onItemSelected: controller.selectMember,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Action Buttons Row (Refresh & Export)
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: controller.onRefresh,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(
                        color: AppColor.getInputBorderColor(isDark),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      backgroundColor: AppColor.getCardColor(isDark),
                    ),
                    child: const Text(
                      AppString.refreshBtnText,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColor.primaryButton,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: controller.onExport,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(
                        color: AppColor.getInputBorderColor(isDark),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      backgroundColor: AppColor.getCardColor(isDark),
                    ),
                    child: const Text(
                      AppString.exportBtnText,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColor.primaryButton,
                      ),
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
}
