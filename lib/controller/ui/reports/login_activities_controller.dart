// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/reports/login_activity_model.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class LoginActivitiesController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxList<LoginActivityModel> activitiesList = <LoginActivityModel>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    activitiesList.assignAll(LoginActivityModel.getMockLoginActivities());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<LoginActivityModel> get filteredActivities {
    if (searchQuery.value.isEmpty) {
      return activitiesList;
    }
    return activitiesList.where((item) {
      return item.memberName.toLowerCase().contains(searchQuery.value) ||
          item.ipAddress.toLowerCase().contains(searchQuery.value) ||
          item.location.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening login activities filter settings...',
    );
  }

  void onDownloadTap() {
    AppToast.showInfo(
      title: 'Export Login Activities',
      description: 'Exporting login activities report...',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
