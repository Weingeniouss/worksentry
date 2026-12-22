// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/workload/workload_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';

class WorkloadFilterCard extends StatelessWidget {
  const WorkloadFilterCard({super.key});

  @override
  Widget build(BuildContext context) {
    final WorkloadController controller = Get.find<WorkloadController>();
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date Range Dropdown Selector
            GestureDetector(
              onTap: controller.openDatePickerModal,
              child: Obx(
                () => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      controller.selectedDateRange.value,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      Icons.arrow_drop_down_rounded,
                      size: 20,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 2x2 Grid Dropdowns Row 1 (Members & Projects)
            Row(
              children: [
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

            // 2x2 Grid Dropdowns Row 2 (Teams & Period)
            Row(
              children: [
                Expanded(
                  child: Obx(
                    () => CommonDropdownField(
                      label: '',
                      valueText: controller.selectedTeam.value,
                      hintText: 'All teams',
                      items: controller.teamOptions,
                      onItemSelected: controller.selectTeam,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Obx(
                    () => CommonDropdownField(
                      label: '',
                      valueText: controller.selectedPeriod.value,
                      hintText: 'Weekly',
                      items: controller.periodOptions,
                      onItemSelected: controller.selectPeriod,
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
