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

          const SizedBox(height: 20),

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

          const SizedBox(height: 16),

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

          const SizedBox(height: 16),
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

        const SizedBox(height: 16),

        // + Request Leave Primary Button
        CommonButton(
          text: AppString.requestLeaveBtn,
          onPressed: controller.onRequestLeave,
        ),

        const SizedBox(height: 20),

        // Empty Leave Requests State Card
        const EmptyLeaveCard(),

        const SizedBox(height: 28),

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
        // Search Bar with Download Icon
        const SearchWithDownloadBar(hintText: 'Search members or projects'),

        const SizedBox(height: 18),

        // List of Approved Leave Cards
        Obx(() {
          final approvedItems = controller.filteredApprovedLeaves;
          return Column(
            children: approvedItems.map<Widget>((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 14.0),
                child: ApprovedLeaveCard(item: item),
              );
            }).toList(),
          );
        }),

        const SizedBox(height: 6),

        // Pagination Info Card
        const LeavePaginationCard(),

        const SizedBox(height: 28),

        // Worked Days Off Section Header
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
        // Search Bar with Download Icon
        const SearchWithDownloadBar(hintText: 'Search members or projects'),

        const SizedBox(height: 18),

        // List of Rejected Leave Cards
        Obx(() {
          final rejectedItems = controller.filteredRejectedLeaves;
          return Column(
            children: rejectedItems.map<Widget>((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 14.0),
                child: RejectedLeaveCard(item: item),
              );
            }).toList(),
          );
        }),

        const SizedBox(height: 6),

        // Pagination Info Card
        const LeavePaginationCard(),

        const SizedBox(height: 28),

        // Worked Days Off Section Header
        _buildWorkedDaysOffSection(themeController, controller),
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
            hintText: hintText,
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
    });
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
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColor.getTitleTextColor(isDark),
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                AppString.workedDaysOffSub,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColor.getSubtitleTextColor(isDark),
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                AppString.dateRangePendingLink,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColor.linkBlue,
                ),
              ),
            ],
          );
        }),
        const SizedBox(height: 16),
        Obx(() {
          final items = controller.filteredWorkedDaysOff;
          return Column(
            children: items.map<Widget>((item) {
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
      ],
    );
  }
}
