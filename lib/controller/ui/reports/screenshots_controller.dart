// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';
import 'package:worksentry/model/reports/screenshot_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class ScreenshotsController extends GetxController {
  final RxInt selectedViewSegment = 0.obs; // 0 = Every 10 min, 1 = All screenshots
  final RxList<ScreenshotItemModel> screenshotsList = <ScreenshotItemModel>[].obs;

  final List<String> viewSegments = ['Every 10 min', 'All screenshots'];

  @override
  void onInit() {
    super.onInit();
    screenshotsList.assignAll(ScreenshotItemModel.getMockScreenshots());
  }

  void selectViewSegment(int index) {
    selectedViewSegment.value = index;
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
