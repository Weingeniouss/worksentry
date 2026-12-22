// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home_controller.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class SettingsController extends GetxController {
  void onItemTap(String title) {
    if (title == AppString.profileSettings) {
      Get.toNamed(AppRoutes.people);
      return;
    }

    if (title == AppString.workspaceSettings) {
      Get.toNamed(AppRoutes.workspace);
      return;
    }

    if (title == AppString.roleChangeLog) {
      Get.toNamed(AppRoutes.roleChangeLog);
      return;
    }

    if (title == AppString.rolesAndPermissions) {
      Get.toNamed(AppRoutes.rolesAndPermissions);
      return;
    }

    if (title == AppString.trackerSettings) {
      Get.toNamed(AppRoutes.screenshotsSettings);
      return;
    }

    if (title == AppString.notificationsSettings) {
      Get.toNamed(AppRoutes.notificationsSettings);
      return;
    }

    if (title == AppString.emailReportsSettings) {
      Get.toNamed(AppRoutes.emailReports);
      return;
    }

    if (title == AppString.screenshots) {
      Get.toNamed(AppRoutes.screenshotsSettings);
      return;
    }

    if (title == AppString.attendanceTitle) {
      Get.back();
      if (Get.isRegistered<HomeController>()) {
        Get.find<HomeController>().changeNavIndex(1);
      } else {
        Get.toNamed(AppRoutes.leave);
      }
      return;
    }

    if (title == AppString.timesheetsTitle) {
      Get.toNamed(AppRoutes.trackedHours);
      return;
    }

    if (title == AppString.tasks) {
      Get.back();
      if (Get.isRegistered<HomeController>()) {
        Get.find<HomeController>().changeNavIndex(2);
      }
      return;
    }

    if (title == AppString.productivity) {
      Get.toNamed(AppRoutes.productivityReport);
      return;
    }

    if (title == AppString.billingSettings) {
      Get.toNamed(AppRoutes.invoices);
      return;
    }

    AppToast.showInfo(
      title: title,
      description: 'Opening $title settings...',
    );
  }
}
