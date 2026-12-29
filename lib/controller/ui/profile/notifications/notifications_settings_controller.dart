// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class NotificationsSettingsController extends GetxController {
  // Global Settings Switches
  final RxBool enableInAppNotifications = true.obs;
  final RxBool enableEmailNotifications = true.obs;

  // Category Defaults (In-App & Email pairs)
  final RxBool attendanceInApp = true.obs;
  final RxBool attendanceEmail = true.obs;

  final RxBool tasksInApp = true.obs;
  final RxBool tasksEmail = true.obs;

  final RxBool leaveRequestsInApp = true.obs;
  final RxBool leaveRequestsEmail = true.obs;

  final RxBool manualTimeInApp = true.obs;
  final RxBool manualTimeEmail = true.obs;

  final RxBool idleTimeInApp = true.obs;
  final RxBool idleTimeEmail = true.obs;

  final RxBool timesheetsInApp = true.obs;
  final RxBool timesheetsEmail = true.obs;

  final RxBool projectsInApp = true.obs;
  final RxBool projectsEmail = true.obs;

  final RxBool screenshotsInApp = true.obs;
  final RxBool screenshotsEmail = true.obs;

  void onSaveGlobalSettings() {
    AppToast.showSuccess(
      title: 'Global Settings Saved',
      description: 'Your default global notification settings have been updated.',
    );
  }

  void onCategoryToggle(String category, String channel, bool value) {
    AppToast.showInfo(
      title: '$category ($channel)',
      description: value ? 'Enabled' : 'Disabled',
    );
  }
}
