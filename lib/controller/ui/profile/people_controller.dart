// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/profile/person_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class PeopleController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxInt selectedViewSegment = 0.obs; // 0 = Active, 1 = Inactive
  final RxList<PersonModel> peopleList = <PersonModel>[].obs;
  final RxString searchQuery = ''.obs;

  final List<String> viewSegments = ['Active', 'Inactive'];

  @override
  void onInit() {
    super.onInit();
    peopleList.assignAll(PersonModel.getMockPeople());
    searchController.addListener(() {
      searchQuery.value = searchController.text.trim().toLowerCase();
    });
  }

  List<PersonModel> get filteredPeople {
    if (searchQuery.value.isEmpty) {
      return peopleList;
    }
    return peopleList.where((item) {
      return item.memberName.toLowerCase().contains(searchQuery.value) ||
          item.email.toLowerCase().contains(searchQuery.value) ||
          item.department.toLowerCase().contains(searchQuery.value);
    }).toList();
  }

  void selectViewSegment(int index) {
    selectedViewSegment.value = index;
  }

  void onInviteByEmail() {
    Get.toNamed(AppRoutes.invitePerson);
  }

  void onAddWithFullDetails() {
    Get.toNamed(AppRoutes.addPerson);
  }

  void onBulkInviteFromFile() {
    AppToast.showInfo(
      title: 'Bulk Invite',
      description: 'Opening file picker for bulk invitations...',
    );
  }

  void onFilterTap() {
    AppToast.showInfo(
      title: 'Filter',
      description: 'Opening members filter options...',
    );
  }

  void onDownloadTap() {
    AppToast.showInfo(
      title: 'Export Members',
      description: 'Exporting workspace members list...',
    );
  }

  void onPersonTap(PersonModel person) {
    AppToast.showInfo(
      title: person.memberName,
      description: 'Viewing details for ${person.memberName}',
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
