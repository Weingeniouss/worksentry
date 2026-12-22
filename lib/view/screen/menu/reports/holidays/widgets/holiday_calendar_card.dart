// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/holidays_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class HolidayCalendarCard extends StatelessWidget {
  const HolidayCalendarCard({super.key});

  @override
  Widget build(BuildContext context) {
    final HolidaysController controller = Get.find<HolidaysController>();
    final ThemeController themeController = Get.find<ThemeController>();

    final List<String> weekDays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final List<String> calendarDays = [
      '28', '29', '30', '31', '1', '2', '3',
      '4', '5', '6', '7', '8', '9', '10',
      '11', '12', '13', '14', '15', '16', '17',
      '18', '19', '20', '21', '22', '23', '24',
      '25', '26', '27', '28', '29', '30', '31'
    ];

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int selectedMode = controller.selectedCalendarMode.value;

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
            // Month Header with Prev/Next Chevrons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  Icons.chevron_left_rounded,
                  size: 26,
                  color: AppColor.getTitleTextColor(isDark),
                ),
                Text(
                  'January 2026',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 26,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Month vs Year Segment Toggle Bar
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColor.getSegmentTrackColor(isDark),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: List.generate(controller.calendarModes.length, (index) {
                  final bool isSelected = selectedMode == index;
                  final String modeTitle = controller.calendarModes[index];

                  return Expanded(
                    child: GestureDetector(
                      onTap: () => controller.selectCalendarMode(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(vertical: 8),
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
                          modeTitle,
                          style: TextStyle(
                            fontSize: 13,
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
            ),

            const SizedBox(height: 16),

            // Today Link
            GestureDetector(
              onTap: controller.onTodayTap,
              child: const Text(
                AppString.todayLink,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColor.primaryButton,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Weekday Column Headers (Sun, Mon, Tue...)
            Row(
              children: weekDays.map((day) {
                return Expanded(
                  child: Center(
                    child: Text(
                      day,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColor.getInputHintColor(isDark),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 12),

            // 7x5 Days Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: calendarDays.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 10,
                crossAxisSpacing: 4,
                childAspectRatio: 1.1,
              ),
              itemBuilder: (context, index) {
                final String dayStr = calendarDays[index];
                final bool isMuted = index < 4; // 28, 29, 30, 31 of Dec

                return Center(
                  child: Text(
                    dayStr,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isMuted
                          ? AppColor.getInputHintColor(isDark).withValues(alpha: 0.5)
                          : AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            // Legend Row (Holiday / Memorial day)
            Row(
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColor.primaryButton,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      AppString.holidayType,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColor.primaryButton,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColor.primaryButton,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      AppString.memorialDayType,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColor.primaryButton,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
