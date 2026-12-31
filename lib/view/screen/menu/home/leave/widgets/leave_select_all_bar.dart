// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/leave_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class LeaveSelectAllBar extends StatelessWidget {
  const LeaveSelectAllBar({super.key});

  @override
  Widget build(BuildContext context) {
    final LeaveController controller = Get.find<LeaveController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int pendingCount = controller.filteredPendingLeaves.length;
      final bool isSelectAll = controller.isSelectAllChecked.value;

      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SizedBox(
                width: 22,
                height: 22,
                child: Checkbox(
                  value: isSelectAll,
                  activeColor: AppColor.primaryButton,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  side: BorderSide(
                    color: AppColor.getInputBorderColor(isDark),
                  ),
                  onChanged: controller.toggleSelectAll,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${AppString.selectAllRequestsPrefix}$pendingCount${AppString.requestsCountSub}',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColor.getSubtitleTextColor(isDark),
                ),
              ),
            ],
          ),
          Icon(
            AppIcon.infoOutline,
            size: 16,
            color: AppColor.getInputHintColor(isDark),
          ),
        ],
      );
    });
  }
}
