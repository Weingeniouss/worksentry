// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/reports/tracked_hours_model.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class TrackedHoursController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxInt selectedViewSegment = 0.obs; // 0 = Hours, 1 = Amount
  final RxList<TrackedHoursModel> trackedHoursList = <TrackedHoursModel>[].obs;
  final RxList<TrackedAmountModel> trackedAmountsList =
      <TrackedAmountModel>[].obs;
  final RxString searchQuery = ''.obs;

  final List<String> viewSegments = ['Hours', 'Amount'];

  @override
  void onInit() {
    super.onInit();
    trackedHoursList.assignAll(TrackedHoursModel.getMockTrackedHours());
    trackedAmountsList.assignAll(TrackedAmountModel.getMockTrackedAmounts());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<TrackedHoursModel> get filteredTrackedHours {
    if (searchQuery.value.isEmpty) {
      return trackedHoursList;
    }
    return trackedHoursList.where((item) {
      return item.memberName.toLowerCase().contains(searchQuery.value) ||
          item.projectName.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  List<TrackedAmountModel> get filteredTrackedAmounts {
    if (searchQuery.value.isEmpty) {
      return trackedAmountsList;
    }
    return trackedAmountsList.where((item) {
      return item.memberName.toLowerCase().contains(searchQuery.value) ||
          item.projectName.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  void selectViewSegment(int index) {
    selectedViewSegment.value = index;
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening filter settings...',
    );
  }

  void onDownloadTap() {
    AppToast.showInfo(
      title: 'Export',
      description: 'Exporting report...',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
