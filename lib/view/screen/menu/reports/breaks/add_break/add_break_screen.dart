// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/add_break_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/add_break_header.dart';

class AddBreakScreen extends StatelessWidget {
  const AddBreakScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AddBreakController controller = Get.isRegistered<AddBreakController>()
        ? Get.find<AddBreakController>()
        : Get.put(AddBreakController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const AddBreakHeader(),

          const SizedBox(height: 20),

          // Main Form Section
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name * Field
                  Obx(() {
                    final bool hasError =
                        controller.nameErrorText.value.isNotEmpty;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonInputField(
                          label: AppString.nameReq,
                          hintText: AppString.breakNameHint,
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

                  // Type * Radio Options Row (Paid vs Unpaid)
                  Obx(() {
                    final bool isDark = themeController.isDarkMode.value;
                    final bool isPaidSelected = controller.isPaid.value;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppString.typeReq,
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
                                    color: isPaidSelected
                                        ? AppColor.getNavActiveBgColor(isDark)
                                        : AppColor.getInputFillColor(isDark),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: isPaidSelected
                                          ? AppColor.primaryButton
                                          : AppColor.getInputBorderColor(isDark),
                                      width: isPaidSelected ? 1.5 : 1.0,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        isPaidSelected
                                            ? Icons.radio_button_checked_rounded
                                            : Icons.radio_button_off_rounded,
                                        size: 18,
                                        color: isPaidSelected
                                            ? AppColor.primaryButton
                                            : AppColor.getSubtitleTextColor(
                                                isDark,
                                              ),
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          AppString.paid,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: isPaidSelected
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                            color: isPaidSelected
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
                                    color: !isPaidSelected
                                        ? AppColor.getNavActiveBgColor(isDark)
                                        : AppColor.getInputFillColor(isDark),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: !isPaidSelected
                                          ? AppColor.primaryButton
                                          : AppColor.getInputBorderColor(isDark),
                                      width: !isPaidSelected ? 1.5 : 1.0,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        !isPaidSelected
                                            ? Icons.radio_button_checked_rounded
                                            : Icons.radio_button_off_rounded,
                                        size: 18,
                                        color: !isPaidSelected
                                            ? AppColor.primaryButton
                                            : AppColor.getSubtitleTextColor(
                                                isDark,
                                              ),
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          AppString.unpaid,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: !isPaidSelected
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                            color: !isPaidSelected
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

                  // Start time * & End time * Row
                  Row(
                    children: [
                      Expanded(
                        child: CommonInputField(
                          label: AppString.startTimeReq,
                          hintText: AppString.timePlaceholder,
                          controller: controller.startTimeController,
                          keyboardType: TextInputType.datetime,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CommonInputField(
                          label: AppString.endTimeReq,
                          hintText: AppString.timePlaceholder,
                          controller: controller.endTimeController,
                          keyboardType: TextInputType.datetime,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // Duration Line
                  Obx(
                    () => Text(
                      '${AppString.durationLabel} ${controller.durationText.value}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColor.primaryButton,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Bottom Action Row (Cancel & Add break)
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
                    text: AppString.addBreakTitle,
                    onPressed: controller.addBreak,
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
