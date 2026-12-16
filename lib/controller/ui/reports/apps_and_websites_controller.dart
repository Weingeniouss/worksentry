// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/reports/apps_and_websites_model.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class AppsAndWebsitesController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxList<AppsAndWebsitesModel> appsList = <AppsAndWebsitesModel>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    appsList.assignAll(AppsAndWebsitesModel.getMockAppsAndWebsites());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<AppsAndWebsitesModel> get filteredAppsList {
    if (searchQuery.value.isEmpty) {
      return appsList;
    }
    return appsList.where((item) {
      return item.appName.toLowerCase().contains(searchQuery.value) ||
          item.projectName.toLowerCase().contains(searchQuery.value) ||
          item.memberName.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening apps & websites filter settings...',
    );
  }

  void onDownloadTap() {
    AppToast.showInfo(
      title: 'Export Report',
      description: 'Exporting apps & websites usage report...',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
