// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/home/team_overview_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class TeamOverviewController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxList<TodayActivityMemberModel> todayActivities =
      <TodayActivityMemberModel>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    todayActivities
        .assignAll(TodayActivityMemberModel.getMockTodayActivities());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<TodayActivityMemberModel> get filteredActivities {
    if (searchQuery.value.isEmpty) {
      return todayActivities;
    }
    return todayActivities.where((item) {
      return item.memberName.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  void onApproveLeave(String memberName) {
    AppToast.showSuccess(
      title: 'Leave Approved',
      description: 'Leave request approved for $memberName.',
    );
  }

  void onRejectLeave(String memberName) {
    AppToast.showInfo(
      title: 'Leave Rejected',
      description: 'Leave request rejected for $memberName.',
    );
  }

  void onOpenTicket() {
    Get.toNamed(AppRoutes.createTicket);
  }

  void onDownloadApp() {
    AppToast.showInfo(
      title: 'Download Desktop App',
      description: 'Starting desktop app installer download...',
    );
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening team overview filter options...',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
