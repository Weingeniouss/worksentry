// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/tasks/new_task_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';

class TaskTagsAttachmentsSection extends StatelessWidget {
  const TaskTagsAttachmentsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final NewTaskController controller = Get.find<NewTaskController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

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
            // Section Header & Subtitle
            Text(
              AppString.tagsAttachmentsHeader,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              AppString.tagsAttachmentsSub,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
              ),
            ),

            const SizedBox(height: 18),

            // Tags Field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonInputField(
                  label: AppString.tagsLabel,
                  hintText: AppString.tagsHint,
                  controller: controller.tagsController,
                ),
                const SizedBox(height: 6),
                Text(
                  AppString.tapToAddTag,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // Attachments (0) Title
            Text(
              AppString.attachmentsCountHeader,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),

            const SizedBox(height: 10),

            // Add Attachments Dashed Box
            GestureDetector(
              onTap: controller.onAddAttachments,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 24,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: AppColor.getInputFillColor(isDark),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColor.getInputBorderColor(isDark),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  children: [
                    const Text(
                      '+ Add attachments',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColor.primaryButton,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      AppString.taskAttachmentsNote,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColor.getInputHintColor(isDark),
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
