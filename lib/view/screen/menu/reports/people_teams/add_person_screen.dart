// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/add_person_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

class AddPersonScreen extends StatelessWidget {
  const AddPersonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AddPersonController controller =
        Get.isRegistered<AddPersonController>()
            ? Get.find<AddPersonController>()
            : Get.put(AddPersonController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            return Row(
              children: [
                IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(
                    Icons.chevron_left_rounded,
                    color: AppColor.getTitleTextColor(isDark),
                    size: 28,
                  ),
                  constraints: const BoxConstraints(),
                  padding: const EdgeInsets.only(right: 12),
                ),
                Text(
                  AppString.addPersonTitle,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            );
          }),

          const SizedBox(height: 20),

          // Main Form Section Body
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Personal Header & Subtitle
                  Obx(() {
                    final bool isDark = themeController.isDarkMode.value;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppString.personalHeader,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColor.getTitleTextColor(isDark),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          AppString.personalSub,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColor.getSubtitleTextColor(isDark),
                            height: 1.35,
                          ),
                        ),
                      ],
                    );
                  }),

                  const SizedBox(height: 18),

                  // First name * Field
                  Obx(() {
                    final bool hasError =
                        controller.firstNameErrorText.value.isNotEmpty;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonInputField(
                          label: AppString.firstNameReq,
                          hintText: AppString.firstNameHint,
                          controller: controller.firstNameController,
                          borderColor: hasError ? AppColor.errorRed : null,
                        ),
                        if (hasError) ...[
                          const SizedBox(height: 6),
                          Text(
                            controller.firstNameErrorText.value,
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

                  // Last name * Field
                  CommonInputField(
                    label: AppString.lastNameReq,
                    hintText: AppString.enterLastNameHint,
                    controller: controller.lastNameController,
                  ),

                  const SizedBox(height: 18),

                  // Email * Field
                  CommonInputField(
                    label: AppString.emailReq,
                    hintText: AppString.enterEmailHint,
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 18),

                  // Phone Field
                  CommonInputField(
                    label: AppString.phoneLabel,
                    hintText: AppString.phoneCodeHint,
                    controller: controller.phoneController,
                    keyboardType: TextInputType.phone,
                  ),

                  const SizedBox(height: 18),

                  // Address Field
                  CommonInputField(
                    label: AppString.locationLabel,
                    hintText: AppString.optionalHint,
                    controller: controller.addressController,
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Bottom Action Row (Cancel & Add person)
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
                    text: AppString.addPersonTitle,
                    onPressed: controller.addPerson,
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
