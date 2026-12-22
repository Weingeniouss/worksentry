// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class EmailReportsController extends GetxController {
  final TextEditingController otherEmailController = TextEditingController();

  // Card 1: Daily report
  final RxBool dailyReportOn = true.obs;
  final RxString dailySendAt = '09:00'.obs;
  final RxBool dailySendOnDaysOff = false.obs;
  final RxBool dailySendWhenNobodyWorked = false.obs;
  final RxBool dailyTeamHoursChecked = true.obs;
  final RxBool dailyHoursByProjectChecked = true.obs;
  final RxBool dailyWaitingForApprovalChecked = true.obs;

  // Card 2: Weekly report
  final RxBool weeklyReportOn = true.obs;
  final RxString weeklyRuns = 'Monday to Sunday'.obs;
  final RxString weeklySendOn = 'Monday'.obs;
  final RxString weeklySendAt = '09:00'.obs;

  final List<String> weekRunsOptions = ['Monday to Sunday', 'Sunday to Saturday'];
  final List<String> daysOptions = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];

  // Card 3: Monthly report
  final RxBool monthlyReportOn = true.obs;
  final RxString monthlySendOn = 'First working day'.obs;
  final RxString monthlySendAt = '09:00'.obs;
  final RxString monthlyAttendanceTable = 'In the email and Excel'.obs;

  final List<String> monthlySendOnOptions = ['First working day', 'First day of month', 'Last day of month'];
  final List<String> attendanceTableOptions = ['In the email and Excel', 'In Excel only', 'In the email only'];

  // Card 4: Task summary
  final RxBool taskSummaryOn = true.obs;
  final RxString taskSummarySendAt = '09:00'.obs;
  final RxBool taskSummarySendOnDaysOff = false.obs;
  final RxString taskSummaryGroupBy = 'Person'.obs;
  final RxBool taskCompletedChecked = true.obs;
  final RxBool taskTimeSpentChecked = true.obs;
  final RxBool taskNewTasksChecked = true.obs;
  final RxBool taskOverdueChecked = true.obs;
  final RxBool taskTimeTrackedNoTaskChecked = false.obs;

  final List<String> taskGroupOptions = ['Person', 'Project'];

  // Card 5: Thresholds (When to point someone out)
  final RxBool absentThresholdChecked = true.obs;
  final RxInt absentWeeklyDays = 2.obs;
  final RxInt absentMonthlyDays = 2.obs;

  final RxBool lateThresholdChecked = true.obs;
  final RxInt lateWeeklyDays = 3.obs;
  final RxInt lateMonthlyDays = 5.obs;

  final RxBool leftEarlyThresholdChecked = true.obs;
  final RxInt leftEarlyWeeklyDays = 3.obs;
  final RxInt leftEarlyMonthlyDays = 5.obs;

  final RxBool lowActivityThresholdChecked = true.obs;
  final RxInt lowActivityWeeklyDays = 3.obs;
  final RxInt lowActivityMonthlyDays = 5.obs;

  final RxBool underHoursThresholdChecked = true.obs;
  final RxInt underHoursWeeklyPercent = 20.obs;
  final RxInt underHoursMonthlyPercent = 20.obs;

  // Card 6: Who is in reports
  final RxString peopleNotInReports = 'No one left out'.obs;
  final List<String> peopleNotInReportsOptions = ['No one left out', 'Only active members'];

  // Card 7: Who gets reports & My email
  final RxBool sendToAllAdmins = true.obs;
  final RxBool receiveDailyReport = true.obs;
  final RxBool receiveWeeklyReport = true.obs;
  final RxBool receiveMonthlyReport = true.obs;
  final RxBool receiveTaskSummary = true.obs;

  // Card 8: Other people
  final RxBool samePeopleForAllReports = true.obs;

  // Card 9: Recent reports tab
  final RxInt recentReportTab = 0.obs; // 0 = Daily, 1 = Weekly, 2 = Monthly, 3 = Task summary

  final List<Map<String, String>> mockRecentReports = [
    {
      'date': '2026-12-20',
      'status': 'Skipped',
      'subtext': 'Not a working day',
      'isSkipped': 'true',
    },
    {
      'date': '2026-12-19',
      'status': 'Skipped',
      'subtext': 'Not a working day',
      'isSkipped': 'true',
    },
    {
      'date': '2026-12-18',
      'status': 'Sent',
      'subtext': '4 sent',
      'isSkipped': 'false',
    },
    {
      'date': '2026-12-17',
      'status': 'Sent',
      'subtext': '4 sent',
      'isSkipped': 'false',
    },
  ];

  void resetThresholdsToDefault() {
    absentWeeklyDays.value = 2;
    absentMonthlyDays.value = 2;
    lateWeeklyDays.value = 3;
    lateMonthlyDays.value = 5;
    leftEarlyWeeklyDays.value = 3;
    leftEarlyMonthlyDays.value = 5;
    lowActivityWeeklyDays.value = 3;
    lowActivityMonthlyDays.value = 5;
    underHoursWeeklyPercent.value = 20;
    underHoursMonthlyPercent.value = 20;

    AppToast.showInfo(
      title: 'Reset',
      description: 'Threshold limits reset to default values.',
    );
  }

  void onAddOtherPerson() {
    final text = otherEmailController.text.trim();
    if (text.isEmpty || !GetUtils.isEmail(text)) {
      AppToast.showError(
        title: 'Invalid Email',
        description: 'Please enter a valid email address.',
      );
      return;
    }

    AppToast.showSuccess(
      title: 'Person Added',
      description: '$text added to report recipients.',
    );
    otherEmailController.clear();
  }

  @override
  void onClose() {
    otherEmailController.dispose();
    super.onClose();
  }
}
