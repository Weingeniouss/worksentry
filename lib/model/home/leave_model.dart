import 'package:worksentry/view/utils/app_string.dart';

class WorkedDayOffModel {
  final String id;
  final String memberName;
  final String date;
  final String day;
  final String workedTime;
  final String suggestedCredit;
  final String credit;
  final String status;

  WorkedDayOffModel({
    required this.id,
    required this.memberName,
    required this.date,
    required this.day,
    required this.workedTime,
    required this.suggestedCredit,
    required this.credit,
    this.status = AppString.pendingTab,
  });

  static List<WorkedDayOffModel> getMockWorkedDaysOff() {
    return [
      WorkedDayOffModel(
        id: '1',
        memberName: 'Yogesh Beldar',
        date: 'Sat, 05 Dec 2026',
        day: AppString.weekendDay,
        workedTime: '0h 57m',
        suggestedCredit: '0 day',
        credit: AppString.fullDayCredit,
      ),
      WorkedDayOffModel(
        id: '2',
        memberName: 'Namrata Rathod',
        date: '—',
        day: '—',
        workedTime: '0h 02m',
        suggestedCredit: '0 day',
        credit: AppString.fullDayCredit,
      ),
      WorkedDayOffModel(
        id: '3',
        memberName: 'Shiwangi Agrawal',
        date: 'Sat, 28 Nov 2026',
        day: AppString.weekendDay,
        workedTime: '1h 35m',
        suggestedCredit: '0 day',
        credit: AppString.fullDayCredit,
      ),
      WorkedDayOffModel(
        id: '4',
        memberName: 'Het Lodariya',
        date: 'Sun, 22 Nov 2026',
        day: AppString.weekendDay,
        workedTime: '0h 04m',
        suggestedCredit: '0 day',
        credit: AppString.fullDayCredit,
      ),
      WorkedDayOffModel(
        id: '5',
        memberName: 'Bhomil Rathod',
        date: 'Sat, 07 Nov 2026',
        day: AppString.weekendDay,
        workedTime: '3h 49m',
        suggestedCredit: '0.5 day',
        credit: AppString.halfDayCredit,
      ),
      WorkedDayOffModel(
        id: '6',
        memberName: 'Kuldeep Singh',
        date: 'Sat, 07 Nov 2026',
        day: AppString.weekendDay,
        workedTime: '2h 41m',
        suggestedCredit: '0.5 day',
        credit: AppString.halfDayCredit,
      ),
    ];
  }
}

class ApprovedLeaveModel {
  final String id;
  final String memberName;
  final String leaveType;
  final String dates;
  final String days;
  final String duration;
  final String note;
  final String approvedBy;
  final String reason;

  ApprovedLeaveModel({
    required this.id,
    required this.memberName,
    required this.leaveType,
    required this.dates,
    required this.days,
    required this.duration,
    required this.note,
    this.approvedBy = 'by Ketan Mehta',
    this.reason = '—',
  });

  static List<ApprovedLeaveModel> getMockApprovedLeaves() {
    return [
      ApprovedLeaveModel(
        id: '1',
        memberName: 'Pratham Desai',
        leaveType: 'Other',
        dates: 'Dec 24 – Dec 25, 2026',
        days: '2',
        duration: AppString.fullDayCredit,
        note: 'going out of station with family',
      ),
      ApprovedLeaveModel(
        id: '2',
        memberName: 'Yogesh Beldar',
        leaveType: 'Annual leave',
        dates: 'Dec 15, 2026',
        days: '1',
        duration: AppString.fullDayCredit,
        note: 'friend marriage',
      ),
      ApprovedLeaveModel(
        id: '3',
        memberName: 'Nilesh Paradva',
        leaveType: 'Other',
        dates: 'Oct 30, 2026',
        days: '1',
        duration: '2nd half',
        note: 'University exam',
      ),
    ];
  }
}

class RejectedLeaveModel {
  final String id;
  final String memberName;
  final String leaveType;
  final String dates;
  final String days;
  final String duration;
  final String note;
  final String rejectedBy;
  final String reason;

  RejectedLeaveModel({
    required this.id,
    required this.memberName,
    required this.leaveType,
    required this.dates,
    required this.days,
    required this.duration,
    required this.note,
    this.rejectedBy = 'by Ketan Mehta',
    this.reason = '—',
  });

  static List<RejectedLeaveModel> getMockRejectedLeaves() {
    return [
      RejectedLeaveModel(
        id: '1',
        memberName: 'Mahesh Vadecha',
        leaveType: 'Vacation',
        dates: 'Nov 12, 2026 – Nov 13, 2026',
        days: '2',
        duration: AppString.fullDayCredit,
        note: 'Go to home town for diwali vacation.',
      ),
    ];
  }
}
