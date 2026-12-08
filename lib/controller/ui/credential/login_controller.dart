// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController(
    text: 'surbhi@weingenious.com',
  );
  final TextEditingController passwordController = TextEditingController();

  final RxBool isPasswordObscure = true.obs;
  final RxBool isRememberMeChecked = false.obs;

  void togglePasswordVisibility() {
    isPasswordObscure.value = !isPasswordObscure.value;
  }

  void toggleRememberMe(bool? value) {
    if (value != null) {
      isRememberMeChecked.value = value;
    }
  }

  void signIn() {
    if (emailController.text.trim().isEmpty) {
      AppToast.showError(
        title: 'Email Required',
        description: 'Please enter your email address.',
      );
      return;
    }

    if (passwordController.text.isEmpty) {
      AppToast.showError(
        title: 'Password Required',
        description: 'Please enter your password.',
      );
      return;
    }

    AppToast.showSuccess(
      title: 'Sign In Successful',
      description: 'Welcome back to WorkSentry!',
    );

    Get.offAllNamed(AppRoutes.mainMenu);
  }

  void goToSignUp() {
    Get.toNamed(AppRoutes.signup);
  }

  void forgotPassword() {
    if (emailController.text.trim().isEmpty) {
      AppToast.showError(
        title: 'Email Required',
        description: 'Please enter your email address to reset password.',
      );
      return;
    }

    AppToast.showInfo(
      title: 'Reset Link Sent',
      description: 'Password reset link sent to ${emailController.text}',
    );
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
