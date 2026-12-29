// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/workspace/workspace_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/widgets/common_switch.dart';

class WorkspacePermissionsCard extends StatelessWidget {
  const WorkspacePermissionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final WorkspaceController controller = Get.find<WorkspaceController>();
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
            Text(
              'Permissions',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 14),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
              height: 1,
            ),
            const SizedBox(height: 14),

            _buildPermissionSwitchRow(
              title: 'Employees can edit tasks',
              value: controller.employeesCanEditTasks.value,
              onChanged: controller.toggleEmployeesCanEditTasks,
              isDark: isDark,
            ),

            _buildDivider(isDark),

            _buildPermissionSwitchRow(
              title: 'Auto-approve manual time requests',
              value: controller.autoApproveManualTime.value,
              onChanged: controller.toggleAutoApproveManualTime,
              isDark: isDark,
            ),

            _buildDivider(isDark),

            _buildPermissionSwitchRow(
              title: 'Project managers can edit manual time',
              value: controller.projectManagersCanEditManualTime.value,
              onChanged: controller.toggleProjectManagersCanEditManualTime,
              isDark: isDark,
            ),

            _buildDivider(isDark),

            _buildPermissionSwitchRow(
              title: 'Add break time to billable hours',
              value: controller.addBreakTimeToBillableHours.value,
              onChanged: controller.toggleAddBreakTimeToBillableHours,
              isDark: isDark,
            ),

            _buildDivider(isDark),

            _buildPermissionSwitchRow(
              title: 'Estimated time required on every task',
              value: controller.estimatedTimeRequiredOnEveryTask.value,
              onChanged: controller.toggleEstimatedTimeRequiredOnEveryTask,
              isDark: isDark,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildPermissionSwitchRow({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool isDark,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColor.getTitleTextColor(isDark),
            ),
          ),
        ),
        CommonSwitch(
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildDivider(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Divider(
        color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
        height: 1,
      ),
    );
  }
}
