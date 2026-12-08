// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/credential/signup_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';
import 'widgets/header_logo_bar.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SignupController controller = Get.isRegistered<SignupController>()
        ? Get.find<SignupController>()
        : Get.put(SignupController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Logo Bar
          const HeaderLogoBar(),

          SizedBox(height: Get.height * 0.03),

          // Main Form Section
          Expanded(child: _buildSignupForm(controller, themeController)),

          // Bottom Navigation Link
          _buildBottomLink(controller, themeController),
        ],
      ),
    );
  }

  Widget _buildSignupForm(
    SignupController controller,
    ThemeController themeController,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sign Up Title
          Obx(
            () => Text(
              AppString.signUpTitle,
              style: TextStyle(
                fontSize: Get.width * 0.075,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(
                  themeController.isDarkMode.value,
                ),
                letterSpacing: -0.5,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // Sign Up Subtitle
          Obx(
            () => Text(
              AppString.signUpSubtitle,
              style: TextStyle(
                fontSize: Get.width * 0.036,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(
                  themeController.isDarkMode.value,
                ),
                height: 1.3,
              ),
            ),
          ),

          SizedBox(height: Get.height * 0.03),

          // First Name & Last Name Row
          Row(
            children: [
              Expanded(
                child: CommonInputField(
                  label: AppString.firstNameReq,
                  hintText: AppString.firstNameHint,
                  controller: controller.firstNameController,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CommonInputField(
                  label: AppString.lastNameReq,
                  hintText: AppString.lastNameHint,
                  controller: controller.lastNameController,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Email Field
          CommonInputField(
            label: AppString.emailReq,
            hintText: AppString.emailHintSignUp,
            controller: controller.emailController,
            keyboardType: TextInputType.emailAddress,
          ),

          const SizedBox(height: 16),

          // Password Field
          Obx(
            () => CommonInputField(
              label: AppString.passwordReq,
              hintText: AppString.passwordCreateHint,
              controller: controller.passwordController,
              obscureText: controller.isPasswordObscure.value,
              helperText: AppString.passwordHelperText,
              suffixIcon: IconButton(
                icon: Icon(
                  controller.isPasswordObscure.value
                      ? AppIcon.visibility
                      : AppIcon.visibilityOff,
                  color: AppColor.getInputHintColor(
                    themeController.isDarkMode.value,
                  ),
                  size: 20,
                ),
                onPressed: controller.togglePasswordVisibility,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Confirm Password Field
          Obx(
            () => CommonInputField(
              label: AppString.confirmPasswordReq,
              hintText: AppString.confirmPasswordHint,
              controller: controller.confirmPasswordController,
              obscureText: controller.isConfirmPasswordObscure.value,
              suffixIcon: IconButton(
                icon: Icon(
                  controller.isConfirmPasswordObscure.value
                      ? AppIcon.visibility
                      : AppIcon.visibilityOff,
                  color: AppColor.getInputHintColor(
                    themeController.isDarkMode.value,
                  ),
                  size: 20,
                ),
                onPressed: controller.toggleConfirmPasswordVisibility,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Terms and Conditions Checkbox Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => SizedBox(
                  width: 24,
                  height: 24,
                  child: Checkbox(
                    value: controller.isAgreeTermsChecked.value,
                    onChanged: controller.toggleAgreeTerms,
                    activeColor: AppColor.primaryButton,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    side: BorderSide(
                      color: AppColor.getInputBorderColor(
                        themeController.isDarkMode.value,
                      ),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 2.0),
                  child: Obx(
                    () => RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColor.getLabelTextColor(
                            themeController.isDarkMode.value,
                          ),
                          height: 1.3,
                        ),
                        children: [
                          const TextSpan(text: AppString.agreeTermsPrefix),
                          TextSpan(
                            text: AppString.termsOfService,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColor.linkBlue,
                            ),
                          ),
                          const TextSpan(text: AppString.agreeTermsAnd),
                          TextSpan(
                            text: AppString.privacyPolicy,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColor.linkBlue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: Get.height * 0.03),

          // Create Account Primary Button
          CommonButton(
            text: AppString.createAnAccount,
            onPressed: controller.createAccount,
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildBottomLink(
    SignupController controller,
    ThemeController themeController,
  ) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Obx(
            () => Text(
              AppString.alreadyHaveAccount,
              style: TextStyle(
                fontSize: 14,
                color: AppColor.getSubtitleTextColor(
                  themeController.isDarkMode.value,
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: controller.goToSignIn,
            child: const Text(
              AppString.signInInstead,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColor.linkBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
