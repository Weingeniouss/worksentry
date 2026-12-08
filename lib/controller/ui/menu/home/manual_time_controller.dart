// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class ManualTimeController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxInt selectedSegmentIndex = 0.obs; // 0 = Pending, 1 = Approved, 2 = Rejected
  final RxString searchQuery = ''.obs;

  final List<String> statusTabs = ['Pending', 'Approved', 'Rejected'];

  @override
  void onInit() {
    super.onInit();
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  void selectSegment(int index) {
    selectedSegmentIndex.value = index;
  }

  void onAddManualTime() {
    Get.toNamed(AppRoutes.addManualTime);
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening manual time filter options...',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
