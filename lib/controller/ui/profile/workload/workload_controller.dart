// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';
import 'package:worksentry/model/profile/workload_model.dart';
import 'package:worksentry/view/screen/menu/reports/screenshots/widgets/date_picker_modal_sheet.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class WorkloadController extends GetxController {
  final RxString selectedDateRange = 'Nov 23 – Dec 18, 2026'.obs;
  final RxString selectedMember = 'All members'.obs;
  final RxString selectedProject = 'All projects'.obs;
  final RxString selectedTeam = 'All teams'.obs;
  final RxString selectedPeriod = 'Weekly'.obs;

  final RxList<WorkloadMemberModel> membersList = <WorkloadMemberModel>[].obs;

  final List<String> memberOptions = [
    'All members',
    'Arpit Radadiya',
    'Bhomil Rathod',
    'Harsh Patel',
    'Harsh Vyas',
    'Het Lodariya',
  ];

  final List<String> projectOptions = [
    'All projects',
    'USST',
    'Veer Diamond',
    'Worksentry',
    'SVGJ',
  ];

  final List<String> teamOptions = [
    'All teams',
    'Development',
    'Design',
    'QA',
  ];

  final List<String> periodOptions = [
    'Weekly',
    'Monthly',
    'Daily',
  ];

  @override
  void onInit() {
    super.onInit();
    membersList.assignAll(WorkloadMemberModel.getMockWorkloadMembers());
  }

  void selectMember(String member) {
    selectedMember.value = member;
  }

  void selectProject(String project) {
    selectedProject.value = project;
  }

  void selectTeam(String team) {
    selectedTeam.value = team;
  }

  void selectPeriod(String period) {
    selectedPeriod.value = period;
  }

  void openDatePickerModal() {
    Get.dialog(
      DatePickerModalSheet(
        currentSelectedDate: 'December 18th, 2026',
        onDateSelected: (date) {
          selectedDateRange.value = date;
        },
      ),
      barrierDismissible: true,
    );
  }

  void onExport() {
    AppToast.showInfo(
      title: 'Export Workload',
      description: 'Exporting workload report...',
    );
  }
}
