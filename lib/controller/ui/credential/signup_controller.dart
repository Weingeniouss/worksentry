// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class SignupController extends GetxController {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final RxBool isPasswordObscure = true.obs;
  final RxBool isConfirmPasswordObscure = true.obs;
  final RxBool isAgreeTermsChecked = false.obs;

  void togglePasswordVisibility() {
    isPasswordObscure.value = !isPasswordObscure.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordObscure.value = !isConfirmPasswordObscure.value;
  }

  void toggleAgreeTerms(bool? value) {
    if (value != null) {
      isAgreeTermsChecked.value = value;
    }
  }

  void createAccount() {
    if (firstNameController.text.trim().isEmpty) {
      AppToast.showError(
        title: 'First Name Required',
        description: 'Please enter your first name.',
      );
      return;
    }

    if (lastNameController.text.trim().isEmpty) {
      AppToast.showError(
        title: 'Last Name Required',
        description: 'Please enter your last name.',
      );
      return;
    }

    if (emailController.text.trim().isEmpty) {
      AppToast.showError(
        title: 'Email Required',
        description: 'Please enter your email address.',
      );
      return;
    }

    if (passwordController.text.length < 8) {
      AppToast.showError(
        title: 'Invalid Password',
        description: 'Password must be at least 8 characters long.',
      );
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      AppToast.showError(
        title: 'Password Mismatch',
        description: 'Passwords do not match.',
      );
      return;
    }

    if (!isAgreeTermsChecked.value) {
      AppToast.showError(
        title: 'Terms Required',
        description: 'Please agree to the Terms of Service & Privacy Policy.',
      );
      return;
    }

    AppToast.showSuccess(
      title: 'Account Created',
      description: 'Welcome to WorkSentry! Your 9-day trial has started.',
    );

    Get.offAllNamed(AppRoutes.mainMenu);
  }

  void goToSignIn() {
    Get.back();
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
