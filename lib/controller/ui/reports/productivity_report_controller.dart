// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class ProductivityReportController extends GetxController {
  final RxInt selectedViewSegment = 0.obs; // 0 = Per department, 1 = Per member
  final RxInt selectedChartTab = 0.obs; // 0 = Chart, 1 = Table

  final List<String> viewSegments = ['Per department', 'Per member'];
  final List<String> chartTabs = ['Chart', 'Table'];

  void selectViewSegment(int index) {
    selectedViewSegment.value = index;
  }

  void selectChartTab(int index) {
    selectedChartTab.value = index;
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening date & department filter settings...',
    );
  }

  void onViewAllProductiveApps() {
    AppToast.showInfo(
      title: 'Productive Apps',
      description: 'Viewing all 19 productive applications...',
    );
  }
}
