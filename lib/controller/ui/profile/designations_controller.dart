// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/profile/designation_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class DesignationsController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxList<DesignationModel> designationsList = <DesignationModel>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    designationsList.assignAll(DesignationModel.getMockDesignations());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<DesignationModel> get filteredDesignations {
    if (searchQuery.value.isEmpty) {
      return designationsList;
    }
    return designationsList.where((item) {
      return item.title.toLowerCase().contains(searchQuery.value) ||
          item.description.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  void onAddDesignation() {
    Get.toNamed(AppRoutes.addDesignation);
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening designations filter options...',
    );
  }

  void onDownloadTap() {
    AppToast.showInfo(
      title: 'Export',
      description: 'Exporting designations list...',
    );
  }

  void onDesignationTap(DesignationModel designation) {
    AppToast.showInfo(
      title: designation.title,
      description: 'Managing members for ${designation.title}',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
