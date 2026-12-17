// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/holidays_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/home/leave/widgets/search_with_download_bar.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/empty_holidays_card.dart';
import 'widgets/holiday_calendar_card.dart';
import 'widgets/holidays_header.dart';

class HolidaysScreen extends StatelessWidget {
  const HolidaysScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HolidaysController controller = Get.isRegistered<HolidaysController>()
        ? Get.find<HolidaysController>()
        : Get.put(HolidaysController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const HolidaysHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildHolidaysContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildHolidaysContent(
    ThemeController themeController,
    HolidaysController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // List vs Calendar Segment Toggle Bar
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

          // Dynamic Body (List View vs Calendar View)
          Obx(() {
            final bool isCalendarView =
                controller.selectedViewSegment.value == 1;

            if (isCalendarView) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // + Add Holiday Primary Button
                  CommonButton(
                    text: AppString.addHolidayBtn,
                    onPressed: controller.onAddHoliday,
                  ),

                  const SizedBox(height: 20),

                  // Calendar Card
                  const HolidayCalendarCard(),

                  const SizedBox(height: 16),

                  // Subtext
                  Text(
                    AppString.noHolidaysInDatesTitle,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColor.getSubtitleTextColor(
                        themeController.isDarkMode.value,
                      ),
                    ),
                  ),
                ],
              );
            } else {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search Bar with Download Icon
                  SearchWithDownloadBar(
                    hintText: AppString.searchHolidaysHint,
                    searchController: controller.searchController,
                    onFilterTap: controller.onFilterTap,
                    onDownloadTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // + Add Holiday Primary Button
                  CommonButton(
                    text: AppString.addHolidayBtn,
                    onPressed: controller.onAddHoliday,
                  ),

                  const SizedBox(height: 20),

                  // Empty Holidays Card
                  const EmptyHolidaysCard(),
                ],
              );
            }
          }),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
