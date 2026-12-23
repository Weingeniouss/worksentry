// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class AttendanceSettingsController extends GetxController {
  // Working days (Mon, Tue, Wed, Thu, Fri selected by default)
  final RxList<String> selectedWorkingDays = <String>[
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
  ].obs;

  final List<String> allDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  // Timing
  final RxString startTime = '10:00'.obs;
  final RxString endTime = '18:30'.obs;

  // Working duration (in hours, e.g. 8.5)
  final RxDouble workingDurationHours = 8.5.obs;

  // Deviation
  final RxInt startDeviationMinutes = 15.obs;
  final RxInt endDeviationMinutes = 15.obs;

  // Switches & Options
  final RxBool noTrackingOutsideWorkingHours = false.obs;

  // Card 2: Overtime
  final RxBool countOvertime = true.obs;
  final RxString countsAfter = 'Any extra time'.obs;
  final List<String> countsAfterOptions = ['Any extra time', 'After 30 minutes', 'After 1 hour'];
  final RxBool overtimeNeedsApproval = true.obs;

  // Card 3: Weekends and holidays between absences (Sandwich rule)
  final RxBool cutWeekendsBetweenAbsentDays = false.obs;
  final RxString sandwichAppliesTo = 'Weekends and holidays'.obs;
  final List<String> appliesToOptions = ['Weekends and holidays', 'Weekends only', 'Holidays only'];

  final RxString countsAsAbsent = 'Absent or unpaid leave'.obs;
  final List<String> countsAsAbsentOptions = ['Absent or unpaid leave', 'Unpaid leave only'];

  final RxString sandwichWhen = 'Absent before and after'.obs;
  final List<String> whenOptions = ['Absent before and after', 'Absent before only', 'Absent after only'];

  // Card 4: Work on weekends and holidays
  final RxString workOnDaysOffAction = 'Just show it'.obs;
  final List<String> actionOptions = ['Just show it', 'Pay extra rate', 'Comp-off credit'];

  final RxString fullDayAfter = '50% of working duration'.obs;
  final List<String> fullDayOptions = ['50% of working duration', '60% of working duration', '75% of working duration'];

  final RxString halfDayAfter = '25% of working duration'.obs;
  final List<String> halfDayOptions = ['25% of working duration', '30% of working duration', '40% of working duration'];

  final RxBool workOnDaysOffNeedsApproval = false.obs;

  void toggleWorkingDay(String day) {
    if (selectedWorkingDays.contains(day)) {
      if (selectedWorkingDays.length > 1) {
        selectedWorkingDays.remove(day);
      } else {
        AppToast.showError(
          title: 'Minimum Working Day',
          description: 'Select at least 1 working day.',
        );
      }
    } else {
      selectedWorkingDays.add(day);
    }
  }

  void incrementStartDeviation() {
    startDeviationMinutes.value += 5;
  }

  void decrementStartDeviation() {
    if (startDeviationMinutes.value > 0) {
      startDeviationMinutes.value -= 5;
    }
  }

  void incrementEndDeviation() {
    endDeviationMinutes.value += 5;
  }

  void decrementEndDeviation() {
    if (endDeviationMinutes.value > 0) {
      endDeviationMinutes.value -= 5;
    }
  }
}
