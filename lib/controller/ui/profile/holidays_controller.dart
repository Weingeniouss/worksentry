// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/profile/holiday_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class HolidaysController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxInt selectedViewSegment = 0.obs; // 0 = List, 1 = Calendar
  final RxInt selectedCalendarMode = 0.obs; // 0 = Month, 1 = Year
  final RxList<HolidayModel> holidaysList = <HolidayModel>[].obs;
  final RxString searchQuery = ''.obs;

  final List<String> viewSegments = ['List', 'Calendar'];
  final List<String> calendarModes = ['Month', 'Year'];

  @override
  void onInit() {
    super.onInit();
    holidaysList.assignAll(HolidayModel.getMockHolidays());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  void selectViewSegment(int index) {
    selectedViewSegment.value = index;
  }

  void selectCalendarMode(int index) {
    selectedCalendarMode.value = index;
  }

  void onAddHoliday() {
    Get.toNamed(AppRoutes.addHoliday);
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening holiday filter options...',
    );
  }

  void onTodayTap() {
    AppToast.showInfo(
      title: 'Today',
      description: 'Jumped to current date',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
