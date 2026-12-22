// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/people_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/home/leave/widgets/search_with_download_bar.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/people_header.dart';
import 'widgets/people_pagination_card.dart';
import 'widgets/people_quick_actions_card.dart';
import 'widgets/person_card.dart';

class PeopleScreen extends StatelessWidget {
  const PeopleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PeopleController controller = Get.isRegistered<PeopleController>()
        ? Get.find<PeopleController>()
        : Get.put(PeopleController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const PeopleHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildPeopleContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildPeopleContent(
    ThemeController themeController,
    PeopleController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Active vs Inactive Segment Toggle Bar
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            final int selectedSegment = controller.selectedViewSegment.value;

            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColor.getSegmentTrackColor(isDark),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: List.generate(controller.viewSegments.length, (index) {
                  final bool isSelected = selectedSegment == index;
                  final String tabTitle = controller.viewSegments[index];

                  return Expanded(
                    child: GestureDetector(
                      onTap: () => controller.selectViewSegment(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColor.getCardColor(isDark)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: isDark
                                        ? Colors.black.withValues(alpha: 0.3)
                                        : Colors.black.withValues(alpha: 0.05),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ]
                              : [],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          tabTitle,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isSelected
                                ? (isDark ? AppColor.white : AppColor.primaryButton)
                                : AppColor.getSubtitleTextColor(isDark),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            );
          }),

          const SizedBox(height: 16),

          // + Add People Primary Button
          CommonButton(
            text: AppString.addPeopleBtn,
            onPressed: controller.onInviteByEmail,
          ),

          const SizedBox(height: 16),

          // People Quick Actions Card
          const PeopleQuickActionsCard(),

          const SizedBox(height: 16),

          // Search Bar with Download Icon
          SearchWithDownloadBar(
            hintText: AppString.searchMemberHint,
            searchController: controller.searchController,
            onFilterTap: controller.onFilterTap,
            onDownloadTap: controller.onDownloadTap,
          ),

          const SizedBox(height: 20),

          // People Cards List
          Obx(() {
            final items = controller.filteredPeople;
            return Column(
              children: items.map<Widget>((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: PersonCard(
                    item: item,
                    onTap: () => controller.onPersonTap(item),
                  ),
                );
              }).toList(),
            );
          }),

          const SizedBox(height: 6),

          // Pagination Card at Bottom
          const PeoplePaginationCard(),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
