// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/leave_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/approved_leave_card.dart';
import 'widgets/empty_leave_card.dart';
import 'widgets/leave_header.dart';
import 'widgets/leave_pagination_card.dart';
import 'widgets/leave_segment_toggle.dart';
import 'widgets/pending_leave_card.dart';
import 'widgets/rejected_leave_card.dart';
import 'widgets/search_with_download_bar.dart';
import 'widgets/worked_day_off_card.dart';

class LeaveScreen extends StatelessWidget {
  const LeaveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LeaveController controller = Get.isRegistered<LeaveController>()
        ? Get.find<LeaveController>()
        : Get.put(LeaveController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top App Bar Header
          const LeaveHeader(),

          SizedBox(height: Get.height * 0.022),

          // Main Scrollable Content Body
          Expanded(child: _buildLeaveContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildLeaveContent(
    ThemeController themeController,
    LeaveController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status Segment Toggle (Pending, Approved, Rejected)
          const LeaveSegmentToggle(),

          SizedBox(height: Get.height * 0.018),

          // Dynamic Body based on Selected Segment
          Obx(() {
            final int selectedSegment = controller.selectedSegmentIndex.value;

            if (selectedSegment == 1) {
              // --- APPROVED LEAVES VIEW ---
              return _buildApprovedView(themeController, controller);
            } else if (selectedSegment == 2) {
              // --- REJECTED LEAVES VIEW ---
              return _buildRejectedView(themeController, controller);
            } else {
              // --- PENDING LEAVES VIEW (DEFAULT) ---
              return _buildPendingView(themeController, controller);
            }
          }),

          SizedBox(height: Get.height * 0.018),
        ],
      ),
    );
  }

  Widget _buildPendingView(
    ThemeController themeController,
    LeaveController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search Field Container
        _buildSearchBox(
          hintText: AppString.searchMemberTeamLeaveHint,
          themeController: themeController,
          controller: controller,
        ),

        SizedBox(height: Get.height * 0.018),

        // + Request Leave Primary Button
        CommonButton(
          text: AppString.requestLeaveBtn,
          onPressed: controller.onRequestLeave,
        ),

        SizedBox(height: Get.height * 0.022),

        // Pending Leave Requests Cards or Empty State Card
        Obx(() {
          final pendingLeaves = controller.filteredPendingLeaves;

          if (pendingLeaves.isEmpty) {
            return const EmptyLeaveCard();
          }

          return Column(
            children: pendingLeaves.map<Widget>((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 14.0),
                child: PendingLeaveCard(
                  item: item,
                  onApprove: () => controller.onApprovePendingLeave(item),
                  onReject: () => controller.onRejectPendingLeave(item),
                ),
              );
            }).toList(),
          );
        }),

        SizedBox(height: Get.height * 0.03),

        // Worked Days Off Section Header
        _buildWorkedDaysOffSection(themeController, controller),
      ],
    );
  }

  Widget _buildApprovedView(
    ThemeController themeController,
    LeaveController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SearchWithDownloadBar(
          hintText: AppString.searchMemberTeamLeaveHint,
          searchController: controller.searchController,
          onFilterTap: controller.onFilterTap,
          onDownloadTap: controller.onDownloadTap,
        ),

        SizedBox(height: Get.height * 0.02),

        Obx(() {
          final approved = controller.filteredApprovedLeaves;
          return Column(
            children: approved.map<Widget>((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ApprovedLeaveCard(item: item),
              );
            }).toList(),
          );
        }),

        SizedBox(height: Get.height * 0.008),

        const LeavePaginationCard(),

        SizedBox(height: Get.height * 0.018),

        _buildWorkedDaysOffSection(themeController, controller),
      ],
    );
  }

  Widget _buildRejectedView(
    ThemeController themeController,
    LeaveController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SearchWithDownloadBar(
          hintText: AppString.searchMemberTeamLeaveHint,
          searchController: controller.searchController,
          onFilterTap: controller.onFilterTap,
          onDownloadTap: controller.onDownloadTap,
        ),

        SizedBox(height: Get.height * 0.02),

        Obx(() {
          final rejected = controller.filteredRejectedLeaves;
          return Column(
            children: rejected.map<Widget>((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: RejectedLeaveCard(item: item),
              );
            }).toList(),
          );
        }),

        SizedBox(height: Get.height * 0.008),

        const LeavePaginationCard(),

        SizedBox(height: Get.height * 0.018),

        _buildWorkedDaysOffSection(themeController, controller),
      ],
    );
  }

  Widget _buildWorkedDaysOffSection(
    ThemeController themeController,
    LeaveController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(() {
          final bool isDark = themeController.isDarkMode.value;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppString.workedDaysOffHeader,
                style: TextStyle(
                  fontSize: Get.width * 0.045,
                  fontWeight: FontWeight.w800,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                AppString.workedDaysOffSub,
                style: TextStyle(
                  fontSize: Get.width * 0.033,
                  fontWeight: FontWeight.w400,
                  color: AppColor.getSubtitleTextColor(isDark),
                  height: 1.35,
                ),
              ),
            ],
          );
        }),

        SizedBox(height: Get.height * 0.018),

        Obx(() {
          final workedDaysOff = controller.filteredWorkedDaysOff;
          return Column(
            children: workedDaysOff.map<Widget>((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: WorkedDayOffCard(
                  item: item,
                  onApprove: () => controller.onApproveRequest(item),
                  onReject: () => controller.onRejectRequest(item),
                ),
              );
            }).toList(),
          );
        }),
      ],
    );
  }

  Widget _buildSearchBox({
    required String hintText,
    required ThemeController themeController,
    required LeaveController controller,
  }) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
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
              Icons.search_rounded,
              color: AppColor.getInputHintColor(isDark),
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                onChanged: (val) => controller.searchQuery.value = val,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColor.getTitleTextColor(isDark),
                ),
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: TextStyle(
                    fontSize: 13,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
