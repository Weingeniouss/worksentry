import 'package:worksentry/view/utils/app_string.dart';

class AttendanceMemberModel {
  final String id;
  final String name;
  final String project;
  final String totalHours;
  final String startTime;
  final String endTime;
  final String trackedHours;
  final double activityPercentage;
  final String manualHours;

  AttendanceMemberModel({
    required this.id,
    required this.name,
    required this.project,
    required this.totalHours,
    required this.startTime,
    required this.endTime,
    required this.trackedHours,
    required this.activityPercentage,
    required this.manualHours,
  });

  static List<AttendanceMemberModel> getMockData() {
    return [
      AttendanceMemberModel(
        id: '1',
        name: 'Arpit Radadiya',
        project: 'Veer Diamond',
        totalHours: '5h 02m',
        startTime: '11:25',
        endTime: '17:22',
        trackedHours: '3h 36m',
        activityPercentage: 39.59,
        manualHours: '0h 00m',
      ),
      AttendanceMemberModel(
        id: '2',
        name: 'Bhomil Rathod',
        project: 'SVGJ',
        totalHours: '6h 53m',
        startTime: '10:07',
        endTime: '17:30',
        trackedHours: '5h 42m',
        activityPercentage: 80.01,
        manualHours: '0h 00m',
      ),
      AttendanceMemberModel(
        id: '3',
        name: 'Fiyusha Jain',
        project: 'Ratna',
        totalHours: '6h 43m',
        startTime: '10:07',
        endTime: '17:30',
        trackedHours: '4h 47m',
        activityPercentage: 42.24,
        manualHours: '0h 00m',
      ),
      AttendanceMemberModel(
        id: '4',
        name: AppString.nameNotVisible,
        project: 'Weingenious',
        totalHours: '6h 55m',
        startTime: '09:57',
        endTime: '17:30',
        trackedHours: '6h 42m',
        activityPercentage: 82.27,
        manualHours: '0h 00m',
      ),
      AttendanceMemberModel(
        id: '5',
        name: 'Harsh Vyas',
        project: 'Goyam Exports',
        totalHours: '6h 52m',
        startTime: '10:05',
        endTime: '17:30',
        trackedHours: '5h 36m',
        activityPercentage: 65.87,
        manualHours: '0h 00m',
      ),
      AttendanceMemberModel(
        id: '6',
        name: 'Het Lodariya',
        project: 'TrueYou',
        totalHours: '5h 55m',
        startTime: '10:07',
        endTime: '17:30',
        trackedHours: '3h 23m',
        activityPercentage: 39.53,
        manualHours: '0h 00m',
      ),
      AttendanceMemberModel(
        id: '7',
        name: 'Kuldeep Singh',
        project: 'Ashth',
        totalHours: '5h 16m',
        startTime: '10:01',
        endTime: '17:30',
        trackedHours: '4h 50m',
        activityPercentage: 78.03,
        manualHours: '0h 00m',
      ),
      AttendanceMemberModel(
        id: '8',
        name: 'Mitanshi Mehta',
        project: 'Verma, Eternal Elegance',
        totalHours: '3h 38m',
        startTime: '13:24',
        endTime: '17:30',
        trackedHours: '3h 21m',
        activityPercentage: 79.23,
        manualHours: '0h 00m',
      ),
      AttendanceMemberModel(
        id: '9',
        name: AppString.nameNotVisible,
        project: 'Elmire, Kavera',
        totalHours: '4h 45m',
        startTime: '10:08',
        endTime: '17:30',
        trackedHours: '4h 10m',
        activityPercentage: 77.19,
        manualHours: '0h 00m',
      ),
      AttendanceMemberModel(
        id: '10',
        name: 'VedPrakash Pandey',
        project: 'USST',
        totalHours: '5h 43m',
        startTime: '09:58',
        endTime: '17:30',
        trackedHours: '4h 30m',
        activityPercentage: 72.60,
        manualHours: '0h 00m',
      ),
      AttendanceMemberModel(
        id: '11',
        name: 'Yogesh Beldar',
        project: 'USST',
        totalHours: '5h 01m',
        startTime: '10:08',
        endTime: '17:30',
        trackedHours: '4h 25m',
        activityPercentage: 55.44,
        manualHours: '0h 00m',
      ),
    ];
  }
}
