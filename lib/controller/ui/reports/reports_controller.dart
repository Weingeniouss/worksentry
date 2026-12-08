// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';
import 'package:worksentry/model/reports/report_item_model.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class ReportsController extends GetxController {
  final RxList<ReportItemModel> reportsList = <ReportItemModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    reportsList.assignAll(ReportItemModel.getReportCategories());
  }

  void onViewTrackedHours() {
    AppToast.showInfo(
      title: 'Tracked Hours',
      description: 'Opening total tracked hours report...',
    );
  }

  void onFilterReportRange() {
    AppToast.showInfo(
      title: 'Report Range',
      description: 'Opening team & report range filters...',
    );
  }

  void onReportCategoryTap(ReportItemModel report) {
    AppToast.showInfo(
      title: report.title,
      description: 'Viewing ${report.title} report details',
    );
  }
}
