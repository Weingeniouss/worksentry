// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/manual_time_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/empty_manual_time_card.dart';
import 'widgets/manual_time_header.dart';
import 'widgets/manual_time_segment_toggle.dart';

class ManualTimeScreen extends StatelessWidget {
  const ManualTimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ManualTimeController controller =
        Get.isRegistered<ManualTimeController>()
            ? Get.find<ManualTimeController>()
            : Get.put(ManualTimeController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top App Bar Header
          const ManualTimeHeader(),

          SizedBox(height: Get.height * 0.022),

          // Main Scrollable Body
          Expanded(child: _buildManualTimeContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildManualTimeContent(
    ThemeController themeController,
    ManualTimeController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Field Container
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            return Container(
              decoration: BoxDecoration(
                color: AppColor.getInputFillColor(isDark),
                borderRadius: BorderRadius.circular(16),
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
                  hintText: AppString.searchMemberTaskHint,
                  hintStyle: TextStyle(
                    fontSize: 14,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: AppColor.getInputHintColor(isDark),
                    size: 22,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      Icons.tune_rounded,
                      color: AppColor.getLabelTextColor(isDark),
                      size: 20,
                    ),
                    onPressed: controller.onFilterTap,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
            );
          }),

          SizedBox(height: Get.height * 0.018),

          // + Add Manual Time Primary Button
          CommonButton(
            text: AppString.addManualTimeBtn,
            onPressed: controller.onAddManualTime,
          ),

          SizedBox(height: Get.height * 0.018),

          // Status Segment Toggle (Pending, Approved, Rejected)
          const ManualTimeSegmentToggle(),

          SizedBox(height: Get.height * 0.022),

          // Empty State Card
          const EmptyManualTimeCard(),

          SizedBox(height: Get.height * 0.018),
        ],
      ),
    );
  }
}
