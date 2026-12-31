// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/leave_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/approved_leave_card.dart';
import 'widgets/empty_leave_card.dart';
import 'widgets/leave_and_ot_header.dart';
import 'widgets/leave_bottom_pagination_bar.dart';
import 'widgets/leave_search_filter_card.dart';
import 'widgets/leave_section_header.dart';
import 'widgets/leave_select_all_bar.dart';
import 'widgets/leave_status_segment_bar.dart';
import 'widgets/leave_top_tab_bar.dart';
import 'widgets/pending_leave_card.dart';
import 'widgets/rejected_leave_card.dart';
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
          // Top Header Bar: < WorkSentry  Leave & OT
          const LeaveAndOtHeader(),

          SizedBox(height: Get.height * 0.022),

          // Scrollable Body Content
          Expanded(child: _buildMainBody(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildMainBody(
    ThemeController themeController,
    LeaveController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Main Tabs Bar: Leave | Overtime | Worked days off
          const LeaveTopTabBar(),

          SizedBox(height: Get.height * 0.02),

          // Dynamic Body Based On Top Nav Tab
          Obx(() {
            final int topTab = controller.topTabNavIndex.value;

            if (topTab == 1) {
              // --- OVERTIME TAB VIEW ---
              return _buildOvertimeView(themeController, controller);
            } else if (topTab == 2) {
              // --- WORKED DAYS OFF TAB VIEW ---
              return _buildWorkedDaysOffView(themeController, controller);
            } else {
              // --- LEAVE TAB VIEW (DEFAULT) ---
              return _buildLeaveView(themeController, controller);
            }
          }),

          SizedBox(height: Get.height * 0.022),
        ],
      ),
    );
  }

  Widget _buildLeaveView(
    ThemeController themeController,
    LeaveController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search & Filter Controls Card
        const LeaveSearchFilterCard(),

        SizedBox(height: Get.height * 0.022),

        // Section Header: Leave requests  [+ Request leave]
        const LeaveSectionHeader(),

        SizedBox(height: Get.height * 0.016),

        // Sub-Status Segment Bar: Pending | Approved | Rejected
        const LeaveStatusSegmentBar(),

        SizedBox(height: Get.height * 0.018),

        // Select All Bar: [ ] Select all · 2 requests
        Obx(() {
          if (controller.selectedSegmentIndex.value == 0 &&
              controller.filteredPendingLeaves.isNotEmpty) {
            return const Column(
              children: [
                LeaveSelectAllBar(),
                SizedBox(height: 14),
              ],
            );
          }
          return const SizedBox.shrink();
        }),

        // Dynamic Leave Cards List
        Obx(() {
          final int segment = controller.selectedSegmentIndex.value;

          if (segment == 1) {
            // --- APPROVED LEAVES ---
            final approved = controller.filteredApprovedLeaves;
            if (approved.isEmpty) return const EmptyLeaveCard();

            return Column(
              children: approved.map<Widget>((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: ApprovedLeaveCard(item: item),
                );
              }).toList(),
            );
          } else if (segment == 2) {
            // --- REJECTED LEAVES ---
            final rejected = controller.filteredRejectedLeaves;
            if (rejected.isEmpty) return const EmptyLeaveCard();

            return Column(
              children: rejected.map<Widget>((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: RejectedLeaveCard(item: item),
                );
              }).toList(),
            );
          } else {
            // --- PENDING LEAVES (DEFAULT) ---
            final pending = controller.filteredPendingLeaves;
            if (pending.isEmpty) return const EmptyLeaveCard();

            return Column(
              children: pending.map<Widget>((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: PendingLeaveCard(
                    item: item,
                    isSelected: controller.selectedLeaveIds.contains(item.id),
                    onSelectChanged: (val) => controller.toggleLeaveSelection(item.id),
                    onApprove: () => controller.onApprovePendingLeave(item),
                    onReject: () => controller.onRejectPendingLeave(item),
                  ),
                );
              }).toList(),
            );
          }
        }),

        SizedBox(height: Get.height * 0.012),

        // Bottom Pagination Bar: 1–2 of 2 | Rows per page: 25 ▾ | < 1/1 >
        const LeaveBottomPaginationBar(),
      ],
    );
  }

  Widget _buildOvertimeView(
    ThemeController themeController,
    LeaveController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const LeaveSearchFilterCard(),

        SizedBox(height: Get.height * 0.022),

        const LeaveSectionHeader(),

        SizedBox(height: Get.height * 0.016),

        const LeaveStatusSegmentBar(),

        SizedBox(height: Get.height * 0.018),

        const EmptyLeaveCard(),

        SizedBox(height: Get.height * 0.012),

        const LeaveBottomPaginationBar(),
      ],
    );
  }

  Widget _buildWorkedDaysOffView(
    ThemeController themeController,
    LeaveController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const LeaveSearchFilterCard(),

        SizedBox(height: Get.height * 0.022),

        Obx(() {
          final workedDaysOff = controller.filteredWorkedDaysOff;
          if (workedDaysOff.isEmpty) return const EmptyLeaveCard();

          return Column(
            children: workedDaysOff.map<Widget>((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 14.0),
                child: WorkedDayOffCard(
                  item: item,
                  onApprove: () => controller.onApproveRequest(item),
                  onReject: () => controller.onRejectRequest(item),
                ),
              );
            }).toList(),
          );
        }),

        SizedBox(height: Get.height * 0.012),

        const LeaveBottomPaginationBar(),
      ],
    );
  }
}
