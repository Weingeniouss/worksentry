// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class ScreenshotsSettingsController extends GetxController {
  final RxString screenshotMode = 'Screenshots in the background'.obs;

  final List<String> screenshotModeOptions = [
    'Screenshots in the background',
    'Screenshots in the foreground',
    'Disabled',
  ];

  final RxBool employeesCanDeleteScreenshots = true.obs;
  final RxBool projectManagersCanDeleteScreenshots = true.obs;
  final RxBool employeesCanViewTheirOwnScreenshots = true.obs;
  final RxBool allowScreenshotDownloads = true.obs;

  void selectScreenshotMode(String mode) {
    screenshotMode.value = mode;
    AppToast.showInfo(
      title: 'Screenshot Mode',
      description: 'Updated to: $mode',
    );
  }

  void toggleEmployeesCanDelete(bool value) {
    employeesCanDeleteScreenshots.value = value;
  }

  void toggleProjectManagersCanDelete(bool value) {
    projectManagersCanDeleteScreenshots.value = value;
  }

  void toggleEmployeesCanViewTheirOwn(bool value) {
    employeesCanViewTheirOwnScreenshots.value = value;
  }

  void toggleAllowScreenshotDownloads(bool value) {
    allowScreenshotDownloads.value = value;
  }
}
