import 'package:get/get.dart';
import 'package:worksentry/routes/app_routes.dart';

class HomeController extends GetxController {
  final RxInt currentNavIndex = 0.obs;

  void changeNavIndex(int index) {
    currentNavIndex.value = index;
  }

  void onTeamOverviewTap() {
    Get.toNamed(AppRoutes.teamOverview);
  }

  void onManualTimeTap() {
    Get.toNamed(AppRoutes.manualTime);
  }

  void onTasksTap() {
    currentNavIndex.value = 2; // Navigate to Tasks tab
  }

  void onLeaveTap() {
    Get.toNamed(AppRoutes.leave);
  }

  void onReportsTap() {
    currentNavIndex.value = 3; // Navigate to Reports tab
  }

  void onViewAllActivity() {
    Get.snackbar('Today\'s Activity', 'Viewing all team activities');
  }

  void onUpgradeNow() {
    Get.snackbar('Upgrade Plan', 'Opening subscription plans...');
  }
}
