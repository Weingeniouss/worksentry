// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/real_time_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/live_member_activity_card.dart';
import 'widgets/real_time_filter_card.dart';
import 'widgets/real_time_header.dart';
import 'widgets/real_time_metrics_card.dart';

class RealTimeScreen extends StatelessWidget {
  const RealTimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RealTimeController controller = Get.isRegistered<RealTimeController>()
        ? Get.find<RealTimeController>()
        : Get.put(RealTimeController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const RealTimeHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Section
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filter Controls Card
                  const RealTimeFilterCard(),

                  const SizedBox(height: 16),

                  // 4 Metric Summary Cards Grid
                  const RealTimeMetricsCard(),

                  const SizedBox(height: 20),

                  // Live Member Activity Section Header
                  Obx(() {
                    final bool isDark = themeController.isDarkMode.value;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppString.liveMemberActivityHeader,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColor.getTitleTextColor(isDark),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          AppString.liveMemberActivitySub,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: AppColor.getSubtitleTextColor(isDark),
                          ),
                        ),
                      ],
                    );
                  }),

                  const SizedBox(height: 14),

                  // Live Member Activity Cards List
                  Obx(() {
                    final members = controller.filteredMembers;
                    return Column(
                      children: members.map<Widget>((member) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: LiveMemberActivityCard(member: member),
                        );
                      }).toList(),
                    );
                  }),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
