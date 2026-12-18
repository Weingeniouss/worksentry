// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/tasks/new_task_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/new_task_header.dart';
import 'widgets/task_basics_section.dart';
import 'widgets/task_schedule_estimate_section.dart';
import 'widgets/task_status_people_section.dart';
import 'widgets/task_tags_attachments_section.dart';

class NewTaskScreen extends StatelessWidget {
  const NewTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NewTaskController controller = Get.isRegistered<NewTaskController>()
        ? Get.find<NewTaskController>()
        : Get.put(NewTaskController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const NewTaskHeader(),

          const SizedBox(height: 20),

          // Main Form Section Body
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: const [
                  // Section 1: Basics
                  TaskBasicsSection(),

                  SizedBox(height: 16),

                  // Section 2: Status & people
                  TaskStatusPeopleSection(),

                  SizedBox(height: 16),

                  // Section 3: Schedule & estimate
                  TaskScheduleEstimateSection(),

                  SizedBox(height: 16),

                  // Section 4: Tags & attachments
                  TaskTagsAttachmentsSection(),

                  SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Bottom Action Row (Cancel & Save task)
          Padding(
            padding: const EdgeInsets.only(top: 12.0, bottom: 8.0),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(
                        color: AppColor.getInputBorderColor(
                          themeController.isDarkMode.value,
                        ),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      backgroundColor: AppColor.getCardColor(
                        themeController.isDarkMode.value,
                      ),
                    ),
                    child: Obx(
                      () => Text(
                        AppString.cancel,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColor.getTitleTextColor(
                            themeController.isDarkMode.value,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  flex: 2,
                  child: CommonButton(
                    text: AppString.saveTaskBtn,
                    onPressed: controller.saveTask,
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
