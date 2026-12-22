// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/invite_person_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

class InvitePersonScreen extends StatelessWidget {
  const InvitePersonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final InvitePersonController controller =
        Get.isRegistered<InvitePersonController>()
            ? Get.find<InvitePersonController>()
            : Get.put(InvitePersonController());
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
                  AppString.invitePersonTitle,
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
                  // Subtitle
                  Obx(
                    () => Text(
                      AppString.invitePersonSub,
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
                    hintText: AppString.emailHintSignUp,
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 18),

                  // Role * Dropdown Field
                  Obx(
                    () => CommonDropdownField(
                      label: AppString.statusReq,
                      valueText: controller.selectedRole.value,
                      hintText: AppString.employee,
                      helperText: AppString.roleSubNote,
                      onTap: () {},
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Bottom Action Row (Cancel & Send invite)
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
                    text: AppString.sendInviteBtn,
                    onPressed: controller.sendInvite,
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
