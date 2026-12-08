// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class InvoicesController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter Invoices',
      description: 'Opening invoice filter settings...',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
