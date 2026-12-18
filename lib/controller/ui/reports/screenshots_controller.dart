// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';
import 'package:worksentry/model/reports/screenshot_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/screen/menu/reports/screenshots/widgets/date_picker_modal_sheet.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class ScreenshotsController extends GetxController {
  final RxInt selectedViewSegment = 0.obs; // 0 = Every 10 min, 1 = All screenshots
  final RxList<ScreenshotItemModel> screenshotsList = <ScreenshotItemModel>[].obs;

  final RxString selectedMember = 'Arpit Radadiya'.obs;
  final RxString selectedProject = 'All projects'.obs;
  final RxString selectedDate = 'December 18th, 2026'.obs;

  final List<String> viewSegments = ['Every 10 min', 'All screenshots'];

  final List<String> membersListOptions = [
    'Arpit Radadiya',
    'Bhomil Rathod',
    'Fiyusha Jain',
    'Harsh Vyas',
    'Harsh Patel',
    'Het Lodariya',
    'Ketan Mehta',
  ];

  final List<String> projectsListOptions = [
    'All projects',
    'Dummy',
    'Georgia Carbon',
    'USST',
    'Vault Sentry',
    'Veer Diamond',
    'Worksentry',
  ];

  @override
  void onInit() {
    super.onInit();
    screenshotsList.assignAll(ScreenshotItemModel.getMockScreenshots());
  }

  void selectViewSegment(int index) {
    selectedViewSegment.value = index;
  }

  void selectMember(String member) {
    selectedMember.value = member;
  }

  void selectProject(String project) {
    selectedProject.value = project;
  }

  void selectDate(String date) {
    selectedDate.value = date;
  }

  void previousDay() {
    AppToast.showInfo(
      title: 'Previous Day',
      description: 'Navigating to previous day screenshots...',
    );
  }

  void nextDay() {
    AppToast.showInfo(
      title: 'Next Day',
      description: 'Navigating to next day screenshots...',
    );
  }

  void openDatePickerModal() {
    Get.dialog(
      DatePickerModalSheet(
        currentSelectedDate: selectedDate.value,
        onDateSelected: selectDate,
      ),
      barrierDismissible: true,
    );
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening screenshot filters...',
    );
  }

  void onDownloadTap() {
    AppToast.showInfo(
      title: 'Download',
      description: 'Downloading screenshots archive...',
    );
  }

  void onAddManualTime() {
    Get.toNamed(AppRoutes.addManualTime);
  }

  void onManualTimeRequests() {
    Get.toNamed(AppRoutes.manualTime);
  }

  void onExportAll() {
    AppToast.showInfo(
      title: 'Export All',
      description: 'Exporting all screenshot records...',
    );
  }
}
