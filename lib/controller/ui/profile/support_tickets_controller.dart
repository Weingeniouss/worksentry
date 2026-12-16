// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/routes/app_routes.dart';

class SupportTicketsController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  void onCreateTicket() {
    Get.toNamed(AppRoutes.createTicket);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
