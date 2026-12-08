// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/projects/new_project_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class AttachmentsUploadBox extends StatelessWidget {
  const AttachmentsUploadBox({super.key});

  @override
  Widget build(BuildContext context) {
    final NewProjectController controller = Get.find<NewProjectController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return GestureDetector(
        onTap: controller.onChooseFiles,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          decoration: BoxDecoration(
            color: AppColor.getCardColor(isDark),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColor.getInputBorderColor(isDark),
              width: 1.5,
              style: BorderStyle.solid,
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    '↑ ',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColor.linkBlue,
                    ),
                  ),
                  Text(
                    AppString.chooseFiles,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColor.linkBlue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                AppString.fileTypesNote,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColor.getInputHintColor(isDark),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
