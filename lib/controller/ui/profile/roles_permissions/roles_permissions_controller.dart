// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/profile/roles_permissions_model.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class RolesPermissionsController extends GetxController {
  final TextEditingController peopleSearchController = TextEditingController();

  final RxInt selectedTab = 0.obs; // 0 = Role permissions, 1 = User exceptions, 2 = Privacy settings, 3 = Change history
  final RxString selectedRole = 'Executive Manager'.obs;
  final RxString selectedModule = 'All modules'.obs;
  final RxBool onlyChanges = false.obs;

  final RxList<PermissionGroupModel> permissionGroups = <PermissionGroupModel>[].obs;
  final RxString peopleSearchQuery = ''.obs;
  final Rxn<Map<String, String>> selectedPerson = Rxn<Map<String, String>>();

  // Privacy Settings Switches
  final RxBool allowEmployeeToViewTheirScreenshot = true.obs;
  final RxBool enableScreenshotDeletingForEmployees = true.obs;
  final RxBool enableScreenshotDeletingForProjectManagers = true.obs;
  final RxBool allowScreenshotDownloads = true.obs;
  final RxBool projectManagersCanCreateProjects = false.obs;
  final RxBool enableManualTimeEditingForProjectManagers = false.obs;
  final RxBool showOnlyAssignedProjectsToProjectManagers = false.obs;
  final RxBool enableTaskEditingForEmployees = true.obs;

  // Change History Filters
  final RxString selectedChangeType = 'All changes'.obs;
  final RxString selectedChangeRole = 'Any role'.obs;
  final RxString selectedChangePerson = 'Any person'.obs;

  final List<String> changeTypeOptions = ['All changes', 'Role changes', 'Setting changes'];
  final List<String> changeRoleOptions = ['Any role', 'Executive Manager', 'Employee', 'Project Manager'];
  final List<String> changePersonOptions = ['Any person', 'Surbhi Soni', 'Arpit Radadiya'];

  final List<Map<String, String>> mockChangeHistoryList = [
    {
      'when': 'Dec 18, 2026, 5:47 PM',
      'changedBy': 'Surbhi Soni',
      'target': 'Company setting',
      'what': 'Enable Screenshot Deleting for Employees',
      'before': 'Off',
      'after': 'On',
      'action': 'Changed',
    },
    {
      'when': 'Dec 18, 2026, 5:47 PM',
      'changedBy': 'Surbhi Soni',
      'target': 'Company setting',
      'what': 'Allow Screenshot Downloads',
      'before': '—',
      'after': 'On',
      'action': 'Changed',
    },
    {
      'when': 'Dec 2, 2026, 10:25 AM',
      'changedBy': 'Arpit Radadiya',
      'target': 'Role: Employee',
      'what': 'Assign tasks to people',
      'before': 'Allowed (Own)',
      'after': 'Allowed (Project)',
      'action': 'Changed · 23 user(s)',
    },
    {
      'when': 'Dec 2, 2026, 10:25 AM',
      'changedBy': 'Arpit Radadiya',
      'target': 'Role: Employee',
      'what': 'Create tasks',
      'before': 'Allowed (Own)',
      'after': 'Allowed (Project)',
      'action': 'Changed · 23 user(s)',
    },
    {
      'when': 'Dec 2, 2026, 10:17 AM',
      'changedBy': 'Arpit Radadiya',
      'target': 'Role: Employee',
      'what': 'Create tasks',
      'before': 'Not allowed',
      'after': 'Allowed (Own)',
      'action': 'Changed · 23 user(s)',
    },
    {
      'when': 'Dec 2, 2026, 10:17 AM',
      'changedBy': 'Arpit Radadiya',
      'target': 'Role: Employee',
      'what': 'Delete tasks',
      'before': 'Not allowed',
      'after': 'Allowed (Own)',
      'action': 'Changed · 23 user(s)',
    },
    {
      'when': 'Dec 2, 2026, 10:17 AM',
      'changedBy': 'Arpit Radadiya',
      'target': 'Role: Employee',
      'what': 'Assign tasks to people',
      'before': 'Not allowed',
      'after': 'Allowed (Own)',
      'action': 'Changed · 23 user(s)',
    },
    {
      'when': 'Dec 1, 2026, 11:48 AM',
      'changedBy': 'Arpit Radadiya',
      'target': 'Role: Executive Manager',
      'what': 'See the dashboard',
      'before': 'Not allowed',
      'after': 'Allowed (All company)',
      'action': 'Changed',
    },
    {
      'when': 'Dec 1, 2026, 11:47 AM',
      'changedBy': 'Arpit Radadiya',
      'target': 'Role: Executive Manager',
      'what': 'See the dashboard',
      'before': 'Allowed (All company)',
      'after': 'Not allowed',
      'action': 'Changed',
    },
  ];

  final List<Map<String, String>> mockPeopleList = [
    {'name': 'Unnamed', 'role': 'Employee', 'initials': 'U'},
    {'name': 'Unnamed', 'role': 'Employee', 'initials': 'U'},
    {'name': 'Arpit Radadiya', 'role': 'Admin', 'initials': 'AR'},
    {'name': 'Bhomil Rathod', 'role': 'Employee', 'initials': 'BR'},
    {'name': 'Fiyusha Jain', 'role': 'Employee', 'initials': 'FJ'},
    {'name': 'Harsh Patel', 'role': 'Employee', 'initials': 'HP'},
    {'name': 'Harsh Vyas', 'role': 'Employee', 'initials': 'HV'},
  ];

  final List<String> roleOptions = [
    'Executive Manager',
    'Project Manager',
    'Team Lead',
    'Employee',
  ];

  final List<String> moduleOptions = [
    'All modules',
    'Dashboard',
    'Timesheet',
    'Attendance',
    'Activity',
    'Screenshots',
    'Real time',
    'Reports',
    'Workload',
    'Projects',
    'Tasks',
    'Teams',
    'People',
    'Time approvals',
    'Leave',
    'Settings',
    'Support',
    'Client billing',
  ];

  @override
  void onInit() {
    super.onInit();
    permissionGroups.assignAll(PermissionGroupModel.getMockPermissionGroups());
    peopleSearchController.addListener(() {
      peopleSearchQuery.value = peopleSearchController.text.trim().toLowerCase();
    });
  }

  List<Map<String, String>> get filteredPeopleList {
    if (peopleSearchQuery.value.isEmpty) {
      return mockPeopleList;
    }
    return mockPeopleList
        .where((person) =>
            person['name']!.toLowerCase().contains(peopleSearchQuery.value) ||
            person['role']!.toLowerCase().contains(peopleSearchQuery.value))
        .toList();
  }

  void selectTab(int index) {
    selectedTab.value = index;
  }

  void selectRole(String role) {
    selectedRole.value = role;
  }

  void selectModule(String module) {
    selectedModule.value = module;
  }

  void toggleOnlyChanges(bool value) {
    onlyChanges.value = value;
  }

  void selectPerson(Map<String, String>? person) {
    selectedPerson.value = person;
  }

  void toggleGroupExpansion(int index) {
    final group = permissionGroups[index];
    permissionGroups[index] = group.copyWith(isExpanded: !group.isExpanded);
  }

  void toggleItemPermission(int groupIndex, int itemIndex, bool value) {
    final group = permissionGroups[groupIndex];
    final updatedItems = List<PermissionItemModel>.from(group.items);
    final item = updatedItems[itemIndex];

    updatedItems[itemIndex] = item.copyWith(
      isEnabled: value,
      scope: value ? (item.scope == 'Disabled' ? 'Everyone' : item.scope) : 'Disabled',
    );

    int newEnabledCount = updatedItems.where((i) => i.isEnabled).length;

    permissionGroups[groupIndex] = group.copyWith(
      items: updatedItems,
      enabledCount: newEnabledCount,
    );
  }

  void onRefreshHistory() {
    AppToast.showInfo(
      title: 'Refresh',
      description: 'Refreshing change history logs...',
    );
  }

  void onExportCsv() {
    AppToast.showInfo(
      title: 'Export',
      description: 'Exporting change history as CSV...',
    );
  }

  void resetToDefault() {
    permissionGroups.assignAll(PermissionGroupModel.getMockPermissionGroups());
    AppToast.showInfo(
      title: 'Reset',
      description: 'Permissions reset to default settings.',
    );
  }

  void onDiscard() {
    permissionGroups.assignAll(PermissionGroupModel.getMockPermissionGroups());
    AppToast.showInfo(
      title: 'Discarded',
      description: 'Changes discarded.',
    );
  }

  void onSaveChanges() {
    AppToast.showSuccess(
      title: 'Success',
      description: 'Roles & permissions saved successfully.',
    );
  }

  @override
  void onClose() {
    peopleSearchController.dispose();
    super.onClose();
  }
}
