// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import 'app_color.dart';

class AppToast {
  static void showError({
    required String title,
    required String description,
    BuildContext? context,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.error,
      style: ToastificationStyle.minimal,
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColor.titleText,
        ),
      ),
      description: Text(
        description,
        style: const TextStyle(color: AppColor.subtitleText),
      ),
      primaryColor: AppColor.errorRed,
      foregroundColor: AppColor.titleText,
      autoCloseDuration: const Duration(seconds: 4),
      animationDuration: const Duration(milliseconds: 300),
      borderRadius: BorderRadius.circular(12),
    );
  }

  static void showSuccess({
    required String title,
    required String description,
    BuildContext? context,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.minimal,
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColor.titleText,
        ),
      ),
      description: Text(
        description,
        style: const TextStyle(color: AppColor.subtitleText),
      ),
      primaryColor: AppColor.successGreen,
      foregroundColor: AppColor.titleText,
      autoCloseDuration: const Duration(seconds: 4),
      borderRadius: BorderRadius.circular(12),
    );
  }

  static void showInfo({
    required String title,
    required String description,
    BuildContext? context,
  }) {
    toastification.show(
      context: context,
      type: ToastificationType.info,
      style: ToastificationStyle.minimal,
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColor.titleText,
        ),
      ),
      description: Text(
        description,
        style: const TextStyle(color: AppColor.subtitleText),
      ),
      primaryColor: AppColor.infoBlue,
      foregroundColor: AppColor.titleText,
      autoCloseDuration: const Duration(seconds: 4),
      borderRadius: BorderRadius.circular(12),
    );
  }
}
