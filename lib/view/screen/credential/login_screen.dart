// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/credential/login_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';
import 'widgets/header_logo_bar.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.isRegistered<LoginController>()
        ? Get.find<LoginController>()
        : Get.put(LoginController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Logo Bar
          const HeaderLogoBar(),

          SizedBox(height: Get.height * 0.04),

          // Main Form Section
          Expanded(child: _buildLoginForm(controller, themeController)),

          // Bottom Signup Navigation Link
          _buildBottomLink(controller, themeController),
        ],
      ),
    );
  }

  Widget _buildLoginForm(
    LoginController controller,
    ThemeController themeController,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Title
          Obx(
            () => Text(
              AppString.welcomeTitle,
              style: TextStyle(
                fontSize: Get.width * 0.075,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(
                  themeController.isDarkMode.value,
                ),
                height: 1.2,
                letterSpacing: -0.5,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // Welcome Subtitle
          Obx(
            () => Text(
              AppString.welcomeSubtitle,
              style: TextStyle(
                fontSize: Get.width * 0.038,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(
                  themeController.isDarkMode.value,
                ),
              ),
            ),
          ),

          SizedBox(height: Get.height * 0.035),

          // Email Field
          CommonInputField(
            label: AppString.email,
            hintText: AppString.emailHintLogin,
            controller: controller.emailController,
            keyboardType: TextInputType.emailAddress,
          ),

          const SizedBox(height: 20),

          // Password Field with obscure toggle
          Obx(
            () => CommonInputField(
              label: AppString.password,
              hintText: AppString.passwordHint,
              controller: controller.passwordController,
              obscureText: controller.isPasswordObscure.value,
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

          // Remember Me & Forgot Password Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Obx(
                    () => SizedBox(
                      width: 24,
                      height: 24,
                      child: Checkbox(
                        value: controller.isRememberMeChecked.value,
                        onChanged: controller.toggleRememberMe,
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
                  Obx(
                    () => GestureDetector(
                      onTap: () => controller.toggleRememberMe(
                        !controller.isRememberMeChecked.value,
                      ),
                      child: Text(
                        AppString.rememberMe,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColor.getLabelTextColor(
                            themeController.isDarkMode.value,
                          ),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: controller.forgotPassword,
                child: const Text(
                  AppString.forgotPassword,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColor.linkBlue,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: Get.height * 0.035),

          // Sign In Primary Button with Loading State
          Obx(
            () => CommonButton(
              text: AppString.signIn,
              isLoading: controller.isLoading.value,
              onPressed: controller.signIn,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomLink(
    LoginController controller,
    ThemeController themeController,
  ) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0, bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Obx(
            () => Text(
              AppString.newOnPlatform,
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
            onTap: controller.goToSignUp,
            child: const Text(
              AppString.createAnAccount,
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
