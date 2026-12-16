// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';
import 'package:worksentry/model/reports/report_item_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class ReportsController extends GetxController {
  final RxList<ReportItemModel> reportsList = <ReportItemModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    reportsList.assignAll(ReportItemModel.getReportCategories());
  }

  void onViewTrackedHours() {
    Get.toNamed(AppRoutes.trackedHours);
  }

  void onFilterReportRange() {
    AppToast.showInfo(
      title: 'Report Range',
      description: 'Opening team & report range filters...',
    );
  }

  void onReportCategoryTap(ReportItemModel report) {
    if (report.title == AppString.productivity || report.id == '1') {
      Get.toNamed(AppRoutes.productivityReport);
      return;
    }

    if (report.title == AppString.trackedHours || report.id == '2') {
      Get.toNamed(AppRoutes.trackedHours);
      return;
    }

    if (report.title == AppString.activityLevel || report.id == '3') {
      Get.toNamed(AppRoutes.activityLevelReport);
      return;
    }

    if (report.title == AppString.appsAndWebsites || report.id == '4') {
      Get.toNamed(AppRoutes.appsAndWebsitesReport);
      return;
    }

    if (report.title == AppString.screenshots || report.id == '5') {
      Get.toNamed(AppRoutes.screenshotsReport);
      return;
    }

    if (report.title == AppString.loginActivities || report.id == '6') {
      Get.toNamed(AppRoutes.loginActivitiesReport);
      return;
    }

    AppToast.showInfo(
      title: report.title,
      description: 'Viewing ${report.title} report details',
    );
  }
}
