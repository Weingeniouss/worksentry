// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/api/credential/login_api_controller.dart';
import 'package:worksentry/model/credential/login_response_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController(
    text: AppString.emailHintLogin,
  );
  final TextEditingController passwordController = TextEditingController(
    text: 'Weingenious@2026',
  );

  final RxBool isPasswordObscure = true.obs;
  final RxBool isRememberMeChecked = false.obs;

  final LoginApiController _apiController = LoginApiController.instance;

  RxBool get isLoading => _apiController.isApiLoading;
  Rx<LoginResponseModel?> get currentUser => _apiController.currentUser;

  void togglePasswordVisibility() {
    isPasswordObscure.value = !isPasswordObscure.value;
  }

  void toggleRememberMe(bool? value) {
    if (value != null) {
      isRememberMeChecked.value = value;
    }
  }

  /// Handles Sign In UI action and calls [LoginApiController]
  Future<void> signIn() async {
    if (emailController.text.trim().isEmpty) {
      AppToast.showError(
        title: AppString.emailRequiredTitle,
        description: AppString.emailRequiredDesc,
      );
      return;
    }

    if (passwordController.text.isEmpty) {
      AppToast.showError(
        title: AppString.passwordRequiredTitle,
        description: AppString.passwordRequiredDesc,
      );
      return;
    }

    final LoginResponseModel? result = await _apiController.loginUser(
      email: emailController.text.trim(),
      password: passwordController.text,
      rememberMe: isRememberMeChecked.value,
    );

    if (result == null) {
      AppToast.showError(
        title: AppString.signInFailedTitle,
        description: AppString.signInFailedDesc,
      );
      return;
    }

    if (result.error != null && result.error!.isNotEmpty) {
      AppToast.showError(
        title: AppString.loginErrorTitle,
        description: result.error!,
      );
      return;
    }

    if (result.token == null || result.token!.isEmpty) {
      AppToast.showError(
        title: AppString.loginErrorTitle,
        description: AppString.invalidLoginCredentials,
      );
      return;
    }

    AppToast.showSuccess(
      title: AppString.signInSuccessTitle,
      description:
          '${AppString.welcomeBackPrefix}${result.name ?? AppString.defaultUser}!',
    );

    Get.offAllNamed(AppRoutes.mainMenu);
  }

  void goToSignUp() {
    Get.toNamed(AppRoutes.signup);
  }

  void forgotPassword() {
    if (emailController.text.trim().isEmpty) {
      AppToast.showError(
        title: AppString.emailRequiredTitle,
        description: AppString.emailRequiredResetDesc,
      );
      return;
    }

    AppToast.showInfo(
      title: AppString.resetLinkSentTitle,
      description:
          '${AppString.resetLinkSentDescPrefix}${emailController.text.trim()}',
    );
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
