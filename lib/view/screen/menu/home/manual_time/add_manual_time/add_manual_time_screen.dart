// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/add_manual_time_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/profile/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/add_manual_time_header.dart';

class AddManualTimeScreen extends StatelessWidget {
  const AddManualTimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AddManualTimeController controller =
        Get.isRegistered<AddManualTimeController>()
            ? Get.find<AddManualTimeController>()
            : Get.put(AddManualTimeController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const AddManualTimeHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Form Body
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Form Description
                  Obx(
                    () => Text(
                      AppString.addManualTimeSub,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColor.getSubtitleTextColor(
                          themeController.isDarkMode.value,
                        ),
                        height: 1.35,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // For: Member Name Label
                  Obx(
                    () => Text(
                      AppString.forMemberLabel,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColor.getTitleTextColor(
                          themeController.isDarkMode.value,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Project * Dropdown Field
                  Obx(
                    () => CommonDropdownField(
                      label: AppString.projectReq,
                      valueText: controller.selectedProject.value,
                      hintText: AppString.chooseProjectHint,
                      onTap: () {},
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Task Dropdown Field
                  Obx(
                    () => CommonDropdownField(
                      label: AppString.taskLabel,
                      valueText: controller.selectedTask.value,
                      hintText: AppString.chooseTaskHint,
                      onTap: () {},
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Date * Dropdown Field
                  Obx(
                    () => CommonDropdownField(
                      label: AppString.dateReq,
                      valueText: controller.selectedDate.value,
                      hintText: AppString.defaultDateVal,
                      onTap: () {},
                    ),
                  ),

                  const SizedBox(height: 16),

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

                  const SizedBox(height: 18),

                  // What did you work on? * Multiline Field
                  CommonInputField(
                    label: AppString.whatWorkedOnReq,
                    hintText: AppString.atLeast15CharsHint,
                    controller: controller.workDescriptionController,
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Bottom Action Row (Cancel & Save)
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
                    text: AppString.saveBtn,
                    onPressed: controller.saveManualTime,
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
