// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/leave_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class LeaveBottomPaginationBar extends StatelessWidget {
  const LeaveBottomPaginationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final LeaveController controller = Get.find<LeaveController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int pendingCount = controller.filteredPendingLeaves.length;

      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Range Text: 1–2 of 2
          Text(
            '1–$pendingCount of $pendingCount',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: AppColor.getSubtitleTextColor(isDark),
            ),
          ),

          // Middle Dropdown: Rows per page: 25 ▾
          Row(
            children: [
              Text(
                AppString.rowsPerPageLabel,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColor.getSubtitleTextColor(isDark),
                ),
              ),
              const SizedBox(width: 6),
              SizedBox(
                width: 76,
                child: CommonDropdownField(
                  label: '',
                  valueText: controller.rowsPerPage.value,
                  hintText: '25',
                  items: controller.rowsPerPageOptions,
                  onItemSelected: controller.selectRowsPerPage,
                ),
              ),
            ],
          ),

          // Right Pagination Controls: < 1/1 >
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColor.getCardColor(isDark),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColor.getInputBorderColor(isDark),
                  ),
                ),
                child: IconButton(
                  onPressed: null, // Disabled on page 1
                  icon: Icon(
                    AppIcon.chevronLeft,
                    size: 18,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                  padding: EdgeInsets.zero,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '1/1',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColor.getCardColor(isDark),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColor.getInputBorderColor(isDark),
                  ),
                ),
                child: IconButton(
                  onPressed: null, // Disabled on last page
                  icon: Icon(
                    AppIcon.chevronRight,
                    size: 18,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                  padding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ],
      );
    });
  }
}
