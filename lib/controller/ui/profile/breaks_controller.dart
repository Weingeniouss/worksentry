// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/profile/break_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class BreaksController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxList<BreakModel> breaksList = <BreakModel>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    breaksList.assignAll(BreakModel.getMockBreaks());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<BreakModel> get filteredBreaks {
    if (searchQuery.value.isEmpty) {
      return breaksList;
    }
    return breaksList.where((item) {
      return item.title.toLowerCase().contains(searchQuery.value) ||
          item.type.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  void onAddBreak() {
    Get.toNamed(AppRoutes.addBreak);
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening break filter settings...',
    );
  }

  void onDownloadTap() {
    AppToast.showInfo(
      title: 'Export Breaks',
      description: 'Exporting breaks schedule...',
    );
  }

  void onBreakTap(BreakModel breakItem) {
    AppToast.showInfo(
      title: breakItem.title,
      description: 'Viewing details for ${breakItem.title}',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
