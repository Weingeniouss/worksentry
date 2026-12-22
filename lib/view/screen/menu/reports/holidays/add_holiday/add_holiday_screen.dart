// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/add_holiday_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/add_holiday_header.dart';

class AddHolidayScreen extends StatelessWidget {
  const AddHolidayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AddHolidayController controller =
        Get.isRegistered<AddHolidayController>()
            ? Get.find<AddHolidayController>()
            : Get.put(AddHolidayController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const AddHolidayHeader(),

          const SizedBox(height: 20),

          // Main Form Section Body
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Type Radio Options Row (Holiday vs Memorial day)
                  Obx(() {
                    final bool isDark = themeController.isDarkMode.value;
                    final bool isHoliday = controller.isHolidayType.value;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Type',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColor.getLabelTextColor(isDark),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => controller.toggleType(true),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                    horizontal: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isHoliday
                                        ? AppColor.getNavActiveBgColor(isDark)
                                        : AppColor.getInputFillColor(isDark),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: isHoliday
                                          ? AppColor.primaryButton
                                          : AppColor.getInputBorderColor(isDark),
                                      width: isHoliday ? 1.5 : 1.0,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        isHoliday
                                            ? Icons.radio_button_checked_rounded
                                            : Icons.radio_button_off_rounded,
                                        size: 18,
                                        color: isHoliday
                                            ? AppColor.primaryButton
                                            : AppColor.getSubtitleTextColor(
                                                isDark,
                                              ),
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          AppString.holidayType,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: isHoliday
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                            color: isHoliday
                                                ? AppColor.primaryButton
                                                : AppColor.getTitleTextColor(
                                                    isDark,
                                                  ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => controller.toggleType(false),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                    horizontal: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: !isHoliday
                                        ? AppColor.getNavActiveBgColor(isDark)
                                        : AppColor.getInputFillColor(isDark),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: !isHoliday
                                          ? AppColor.primaryButton
                                          : AppColor.getInputBorderColor(isDark),
                                      width: !isHoliday ? 1.5 : 1.0,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        !isHoliday
                                            ? Icons.radio_button_checked_rounded
                                            : Icons.radio_button_off_rounded,
                                        size: 18,
                                        color: !isHoliday
                                            ? AppColor.primaryButton
                                            : AppColor.getSubtitleTextColor(
                                                isDark,
                                              ),
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          AppString.memorialDayType,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: !isHoliday
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                            color: !isHoliday
                                                ? AppColor.primaryButton
                                                : AppColor.getTitleTextColor(
                                                    isDark,
                                                  ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  }),

                  const SizedBox(height: 18),

                  // Name * Field
                  Obx(() {
                    final bool hasError =
                        controller.nameErrorText.value.isNotEmpty;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonInputField(
                          label: AppString.nameReq,
                          hintText: AppString.holidayNameHint,
                          controller: controller.nameController,
                          borderColor: hasError ? AppColor.errorRed : null,
                        ),
                        if (hasError) ...[
                          const SizedBox(height: 6),
                          Text(
                            controller.nameErrorText.value,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColor.errorRed,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ],
                    );
                  }),

                  const SizedBox(height: 18),

                  // Dates * Dropdown Field
                  Obx(
                    () => CommonDropdownField(
                      label: AppString.datesReq,
                      valueText: controller.selectedDateRange.value,
                      hintText: AppString.selectDateRangeHint,
                      onTap: () {},
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Applies to Radio Row (Whole workspace vs Selected teams)
                  Obx(() {
                    final bool isDark = themeController.isDarkMode.value;
                    final bool isWorkspace = controller.isWholeWorkspace.value;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppString.appliesToLabel,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColor.getLabelTextColor(isDark),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => controller.toggleAppliesTo(true),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                    horizontal: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isWorkspace
                                        ? AppColor.getNavActiveBgColor(isDark)
                                        : AppColor.getInputFillColor(isDark),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: isWorkspace
                                          ? AppColor.primaryButton
                                          : AppColor.getInputBorderColor(isDark),
                                      width: isWorkspace ? 1.5 : 1.0,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        isWorkspace
                                            ? Icons.radio_button_checked_rounded
                                            : Icons.radio_button_off_rounded,
                                        size: 18,
                                        color: isWorkspace
                                            ? AppColor.primaryButton
                                            : AppColor.getSubtitleTextColor(
                                                isDark,
                                              ),
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          AppString.wholeWorkspace,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: isWorkspace
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                            color: isWorkspace
                                                ? AppColor.primaryButton
                                                : AppColor.getTitleTextColor(
                                                    isDark,
                                                  ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => controller.toggleAppliesTo(false),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                    horizontal: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: !isWorkspace
                                        ? AppColor.getNavActiveBgColor(isDark)
                                        : AppColor.getInputFillColor(isDark),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: !isWorkspace
                                          ? AppColor.primaryButton
                                          : AppColor.getInputBorderColor(isDark),
                                      width: !isWorkspace ? 1.5 : 1.0,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        !isWorkspace
                                            ? Icons.radio_button_checked_rounded
                                            : Icons.radio_button_off_rounded,
                                        size: 18,
                                        color: !isWorkspace
                                            ? AppColor.primaryButton
                                            : AppColor.getSubtitleTextColor(
                                                isDark,
                                              ),
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          AppString.selectedTeams,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: !isWorkspace
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                            color: !isWorkspace
                                                ? AppColor.primaryButton
                                                : AppColor.getTitleTextColor(
                                                    isDark,
                                                  ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  }),

                  const SizedBox(height: 18),

                  // Non-working day Checkbox Card
                  Obx(() {
                    final bool isDark = themeController.isDarkMode.value;

                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppColor.getCardColor(isDark),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: AppColor.getInputBorderColor(isDark),
                          width: 1.0,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: 22,
                                height: 22,
                                child: Checkbox(
                                  value: controller.isNonWorkingDay.value,
                                  onChanged: controller.toggleNonWorkingDay,
                                  activeColor: AppColor.primaryButton,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                AppString.nonWorkingDayCheckbox,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppColor.getTitleTextColor(isDark),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppString.nonWorkingDayNote,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: AppColor.getSubtitleTextColor(isDark),
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 18),

                  // Message Multiline Field
                  CommonInputField(
                    label: AppString.messageLabel,
                    hintText: AppString.messageHint,
                    controller: controller.messageController,
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Bottom Action Row (Cancel & Add holiday)
          Padding(
            padding: const EdgeInsets.only(top: 12.0, bottom: 8.0),
            child: Row(
              children: [
                Expanded(
                  child: Center(
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Obx(
                        () => Text(
                          AppString.cancel,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColor.getSubtitleTextColor(
                              themeController.isDarkMode.value,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: CommonButton(
                    text: AppString.addHolidayTitle,
                    onPressed: controller.addHoliday,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
