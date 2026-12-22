// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/add_designation_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/add_designation_header.dart';

class AddDesignationScreen extends StatelessWidget {
  const AddDesignationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AddDesignationController controller =
        Get.isRegistered<AddDesignationController>()
            ? Get.find<AddDesignationController>()
            : Get.put(AddDesignationController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const AddDesignationHeader(),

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
                          hintText: AppString.designationNameHint,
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

                  const SizedBox(height: 20),

                  // Description Multiline Field
                  CommonInputField(
                    label: AppString.descriptionLabel,
                    hintText: AppString.optionalHint,
                    controller: controller.descriptionController,
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Bottom Action Row (Cancel & Add designation)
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
                    text: AppString.addDesignationTitle,
                    onPressed: controller.addDesignation,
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
