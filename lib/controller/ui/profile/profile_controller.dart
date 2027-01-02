// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/api/credential/login_api_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/profile/profile_option_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class ProfileController extends GetxController {
  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final RxBool showCurrentPassword = false.obs;
  final RxBool showNewPassword = false.obs;
  final RxBool showConfirmPassword = false.obs;

  final RxInt selectedThemeIndex = 0.obs; // 0 = Light, 1 = Dark, 2 = System
  final RxBool isPushNotificationsEnabled = false.obs;

  final RxList<ProfileOptionModel> workspaceOptions = <ProfileOptionModel>[].obs;
  final RxList<ProfileOptionModel> administrationOptions = <ProfileOptionModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    workspaceOptions.assignAll(ProfileOptionModel.getWorkspaceOptions());
    administrationOptions.assignAll(ProfileOptionModel.getAdministrationOptions());

    final ThemeController themeController = Get.find<ThemeController>();
    selectedThemeIndex.value = themeController.isDarkMode.value ? 1 : 0;
  }

  void toggleCurrentPasswordVisibility() {
    showCurrentPassword.value = !showCurrentPassword.value;
  }

  void toggleNewPasswordVisibility() {
    showNewPassword.value = !showNewPassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    showConfirmPassword.value = !showConfirmPassword.value;
  }

  void selectTheme(int index) {
    selectedThemeIndex.value = index;
    final ThemeController themeController = Get.find<ThemeController>();
    if (index == 0) {
      if (themeController.isDarkMode.value) themeController.toggleTheme();
    } else if (index == 1) {
      if (!themeController.isDarkMode.value) themeController.toggleTheme();
    }
  }

  void togglePushNotifications(bool value) {
    isPushNotificationsEnabled.value = value;
    AppToast.showInfo(
      title: 'Notifications',
      description: value ? 'Push notifications enabled' : 'Push notifications disabled',
    );
  }

  void onSaveChanges() {
    if (currentPasswordController.text.isEmpty ||
        newPasswordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      AppToast.showError(
        title: 'Error',
        description: 'Please fill in all password fields.',
      );
      return;
    }

    if (newPasswordController.text != confirmPasswordController.text) {
      AppToast.showError(
        title: 'Error',
        description: 'New password and confirm password do not match.',
      );
      return;
    }

    AppToast.showSuccess(
      title: 'Changes Saved',
      description: 'Your profile settings have been updated successfully.',
    );
  }

  void onOptionTap(ProfileOptionModel option) {
    if (option.title == AppString.peopleAndTeams || option.id == '1') {
      Get.toNamed(AppRoutes.people);
      return;
    }

    if (option.title == AppString.projects || option.id == '2') {
      Get.toNamed(AppRoutes.projects);
      return;
    }

    if (option.title == AppString.invoices || option.id == '3') {
      Get.toNamed(AppRoutes.invoices);
      return;
    }

    if (option.title == AppString.designations || option.id == '4') {
      Get.toNamed(AppRoutes.designations);
      return;
    }

    if (option.title == AppString.departments || option.id == '5') {
      Get.toNamed(AppRoutes.designations);
      return;
    }

    if (option.title == AppString.holidays || option.id == '6') {
      Get.toNamed(AppRoutes.holidays);
      return;
    }

    if (option.title == AppString.breaks || option.id == '7') {
      Get.toNamed(AppRoutes.breaks);
      return;
    }

    if (option.title == AppString.supportAndTickets || option.id == '8') {
      Get.toNamed(AppRoutes.supportTickets);
      return;
    }

    AppToast.showInfo(
      title: option.title,
      description: 'Opening ${option.title} settings...',
    );
  }

  /// Clears stored local session and redirects to Login screen
  Future<void> logout() async {
    await LoginApiController.instance.logout();
    Get.offAllNamed(AppRoutes.login);
    AppToast.showInfo(
      title: 'Logged Out',
      description: 'You have been logged out successfully.',
    );
  }

  @override
  void onClose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
