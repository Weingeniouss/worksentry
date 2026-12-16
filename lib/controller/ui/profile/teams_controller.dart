// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class TeamsController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  void onAddTeam() {
    AppToast.showSuccess(
      title: 'Add Team',
      description: 'Opening new team creation dialog...',
    );
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening teams filter settings...',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
