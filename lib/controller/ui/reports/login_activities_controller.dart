// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/reports/login_activity_model.dart';
import 'package:worksentry/view/screen/menu/reports/screenshots/widgets/date_picker_modal_sheet.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class LoginActivitiesController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final TextEditingController memberSearchController = TextEditingController();

  final RxList<LoginActivityModel> activitiesList = <LoginActivityModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxString memberSearchQuery = ''.obs;

  final RxString selectedMemberText = 'All members'.obs;
  final RxSet<String> selectedMembersSet = <String>{}.obs;
  final RxString selectedDepartment = 'All departments'.obs;
  final RxString selectedDate = 'Today'.obs;

  final List<String> allMembersList = [
    'Arpit Radadiya',
    'Bhomil Rathod',
    'Fiyusha Jain',
    'Harsh Patel',
    'Harsh Vyas',
    'Het Lodariya',
    'Ketan Mehta',
    'Khemesh Soni',
  ];

  final List<String> departmentsListOptions = [
    'All departments',
    'Development',
    'Design',
    'QA',
    'Management',
  ];

  @override
  void onInit() {
    super.onInit();
    activitiesList.assignAll(LoginActivityModel.getMockLoginActivities());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
    memberSearchController.addListener(() {
      memberSearchQuery.value = memberSearchController.text.trim().toLowerCase();
    });
  }

  List<LoginActivityModel> get filteredActivities {
    return activitiesList.where((item) {
      final matchesQuery = searchQuery.value.isEmpty ||
          item.memberName.toLowerCase().contains(searchQuery.value) ||
          item.ipAddress.toLowerCase().contains(searchQuery.value) ||
          item.location.toLowerCase().contains(searchQuery.value);

      bool matchesMemberFilter = true;
      if (selectedMembersSet.isNotEmpty) {
        matchesMemberFilter = selectedMembersSet.contains(item.memberName);
      }

      return matchesQuery && matchesMemberFilter;
    }).toList();
  }

  List<String> get filteredMemberOptions {
    if (memberSearchQuery.value.isEmpty) {
      return allMembersList;
    }
    return allMembersList
        .where((member) => member.toLowerCase().contains(memberSearchQuery.value))
        .toList();
  }

  void toggleMemberSelection(String member) {
    if (selectedMembersSet.contains(member)) {
      selectedMembersSet.remove(member);
    } else {
      selectedMembersSet.add(member);
    }
    _updateMemberText();
  }

  void selectAllMembers() {
    if (selectedMembersSet.length == allMembersList.length) {
      selectedMembersSet.clear();
    } else {
      selectedMembersSet.assignAll(allMembersList);
    }
    _updateMemberText();
  }

  void _updateMemberText() {
    if (selectedMembersSet.isEmpty) {
      selectedMemberText.value = 'All members';
    } else if (selectedMembersSet.length == 1) {
      selectedMemberText.value = selectedMembersSet.first;
    } else {
      selectedMemberText.value = '${selectedMembersSet.length} selected';
    }
  }

  void selectDepartment(String department) {
    selectedDepartment.value = department;
  }

  void selectDate(String date) {
    selectedDate.value = date;
  }

  void openDatePickerModal() {
    Get.dialog(
      DatePickerModalSheet(
        currentSelectedDate: 'December 18th, 2026',
        onDateSelected: (date) {
          selectedDate.value = date;
        },
      ),
      barrierDismissible: true,
    );
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening login activities filter settings...',
    );
  }

  void onExport() {
    AppToast.showInfo(
      title: 'Export',
      description: 'Exporting login activities report...',
    );
  }

  void onDownloadTap() {
    onExport();
  }

  @override
  void onClose() {
    searchController.dispose();
    memberSearchController.dispose();
    super.onClose();
  }
}
