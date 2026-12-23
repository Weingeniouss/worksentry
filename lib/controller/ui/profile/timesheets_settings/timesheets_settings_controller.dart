// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';

class TimesheetsSettingsController extends GetxController {
  // Card 1: Weekly approval
  final RxBool membersSubmitEveryWeek = false.obs;
  final RxString aWeekIsDue = 'On the Monday after'.obs;
  final List<String> aWeekIsDueOptions = [
    'On the Monday after',
    'On the Sunday of week',
    'On the Friday of week',
  ];

  // Card 2: Rules
  final RxBool allowSubmittingWithManualTimeWaiting = false.obs;
  final RxBool lockApprovedWeeks = true.obs;

  // Card 3: Reminders
  final RxBool remindMembers = true.obs;
  final RxBool remindApprovers = true.obs;

  // Card 4: Workload limits
  final RxString underUsedCapacity = 'Under 60% of capacity'.obs;
  final List<String> underUsedOptions = [
    'Under 60% of capacity',
    'Under 50% of capacity',
    'Under 70% of capacity',
  ];

  final RxString overloadedCapacity = 'Over 100% of capacity'.obs;
  final List<String> overloadedOptions = [
    'Over 100% of capacity',
    'Over 110% of capacity',
    'Over 120% of capacity',
  ];

  void toggleMembersSubmitEveryWeek(bool value) {
    membersSubmitEveryWeek.value = value;
  }

  void toggleAllowSubmittingWithManualTimeWaiting(bool value) {
    allowSubmittingWithManualTimeWaiting.value = value;
  }

  void toggleLockApprovedWeeks(bool value) {
    lockApprovedWeeks.value = value;
  }

  void toggleRemindMembers(bool value) {
    remindMembers.value = value;
  }

  void toggleRemindApprovers(bool value) {
    remindApprovers.value = value;
  }
}
