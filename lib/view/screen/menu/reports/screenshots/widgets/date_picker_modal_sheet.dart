// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';

class DatePickerModalSheet extends StatefulWidget {
  final String currentSelectedDate;
  final ValueChanged<String> onDateSelected;

  const DatePickerModalSheet({
    super.key,
    required this.currentSelectedDate,
    required this.onDateSelected,
  });

  @override
  State<DatePickerModalSheet> createState() => _DatePickerModalSheetState();
}

class _DatePickerModalSheetState extends State<DatePickerModalSheet> {
  int selectedDay = 18;

  final List<String> weekDays = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

  final List<Map<String, dynamic>> calendarDays = [
    {'day': '30', 'isCurrentMonth': false},
    {'day': '1', 'isCurrentMonth': true},
    {'day': '2', 'isCurrentMonth': true},
    {'day': '3', 'isCurrentMonth': true},
    {'day': '4', 'isCurrentMonth': true},
    {'day': '5', 'isCurrentMonth': true},
    {'day': '6', 'isCurrentMonth': true},
    {'day': '7', 'isCurrentMonth': true},
    {'day': '8', 'isCurrentMonth': true},
    {'day': '9', 'isCurrentMonth': true},
    {'day': '10', 'isCurrentMonth': true},
    {'day': '11', 'isCurrentMonth': true},
    {'day': '12', 'isCurrentMonth': true},
    {'day': '13', 'isCurrentMonth': true},
    {'day': '14', 'isCurrentMonth': true},
    {'day': '15', 'isCurrentMonth': true},
    {'day': '16', 'isCurrentMonth': true},
    {'day': '17', 'isCurrentMonth': true},
    {'day': '18', 'isCurrentMonth': true},
    {'day': '19', 'isCurrentMonth': true},
    {'day': '20', 'isCurrentMonth': true},
    {'day': '21', 'isCurrentMonth': true},
    {'day': '22', 'isCurrentMonth': true},
    {'day': '23', 'isCurrentMonth': true},
    {'day': '24', 'isCurrentMonth': true},
    {'day': '25', 'isCurrentMonth': true},
    {'day': '26', 'isCurrentMonth': true},
    {'day': '27', 'isCurrentMonth': true},
    {'day': '28', 'isCurrentMonth': true},
    {'day': '29', 'isCurrentMonth': true},
    {'day': '30', 'isCurrentMonth': true},
    {'day': '31', 'isCurrentMonth': true},
    {'day': '1', 'isCurrentMonth': false},
    {'day': '2', 'isCurrentMonth': false},
    {'day': '3', 'isCurrentMonth': false},
  ];

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Dialog(
        backgroundColor: AppColor.getCardColor(isDark),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Month Header Row with Prev / Next Chevrons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColor.getSegmentTrackColor(isDark),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      AppIcon.chevronLeft,
                      size: 20,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                  Text(
                    'December 2026',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColor.getSegmentTrackColor(isDark),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      AppIcon.chevronRight,
                      size: 20,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Weekday Headers (Mo, Tu, We, Th, Fr, Sa, Su)
              Row(
                children: weekDays.map((day) {
                  return Expanded(
                    child: Center(
                      child: Text(
                        day,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColor.getInputHintColor(isDark),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 12),

              // Calendar Days Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: calendarDays.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 6,
                  childAspectRatio: 1.0,
                ),
                itemBuilder: (context, index) {
                  final item = calendarDays[index];
                  final String dayText = item['day'];
                  final bool isCurrentMonth = item['isCurrentMonth'];
                  final int dayNum = int.tryParse(dayText) ?? 0;
                  final bool isSelected = isCurrentMonth && dayNum == selectedDay;

                  return GestureDetector(
                    onTap: () {
                      if (isCurrentMonth) {
                        setState(() {
                          selectedDay = dayNum;
                        });
                        widget.onDateSelected('December ${dayText}th, 2026');
                        Get.back();
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColor.getSegmentTrackColor(isDark)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        dayText,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected
                              ? AppColor.primaryButton
                              : (isCurrentMonth
                                  ? AppColor.getTitleTextColor(isDark)
                                  : AppColor.getInputHintColor(isDark)
                                      .withValues(alpha: 0.4)),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      );
    });
  }
}
