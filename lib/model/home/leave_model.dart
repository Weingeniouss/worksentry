import 'package:worksentry/view/utils/app_string.dart';

class PendingLeaveModel {
  final String id;
  final String memberName;
  final String leaveType;
  final String dates;
  final String days;
  final String duration;
  final String reasonToApply;
  final String status;

  PendingLeaveModel({
    required this.id,
    required this.memberName,
    required this.leaveType,
    required this.dates,
    required this.days,
    required this.duration,
    required this.reasonToApply,
    this.status = AppString.pendingTab,
  });

  static List<PendingLeaveModel> getMockPendingLeaves() {
    return [
      PendingLeaveModel(
        id: '1',
        memberName: 'Arpit Radadiya',
        leaveType: 'Casual Leave',
        dates: 'Dec 28 – Dec 29, 2026',
        days: '2',
        duration: AppString.fullDayCredit,
        reasonToApply: 'Family function & personal work at home.',
      ),
      PendingLeaveModel(
        id: '2',
        memberName: 'Surbhi Soni',
        leaveType: 'Medical Leave',
        dates: 'Dec 30, 2026',
        days: '1',
        duration: AppString.fullDayCredit,
        reasonToApply: 'Doctor appointment & urgent health checkup.',
      ),
    ];
  }
}

class WorkedDayOffModel {
  final String id;
  final String memberName;
  final String date;
  final String day;
  final String workedTime;
  final String suggestedCredit;
  final String credit;
  final String reasonToApply;
  final String status;

  WorkedDayOffModel({
    required this.id,
    required this.memberName,
    required this.date,
    required this.day,
    required this.workedTime,
    required this.suggestedCredit,
    required this.credit,
    required this.reasonToApply,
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
        reasonToApply: 'Overtime work for sprint delivery.',
      ),
      WorkedDayOffModel(
        id: '2',
        memberName: 'Namrata Rathod',
        date: 'Sun, 29 Nov 2026',
        day: AppString.weekendDay,
        workedTime: '0h 02m',
        suggestedCredit: '0 day',
        credit: AppString.fullDayCredit,
        reasonToApply: 'Client emergency bug fix support.',
      ),
      WorkedDayOffModel(
        id: '3',
        memberName: 'Shiwangi Agrawal',
        date: 'Sat, 28 Nov 2026',
        day: AppString.weekendDay,
        workedTime: '1h 35m',
        suggestedCredit: '0 day',
        credit: AppString.fullDayCredit,
        reasonToApply: 'Weekend client demo preparation.',
      ),
      WorkedDayOffModel(
        id: '4',
        memberName: 'Het Lodariya',
        date: 'Sun, 22 Nov 2026',
        day: AppString.weekendDay,
        workedTime: '0h 04m',
        suggestedCredit: '0 day',
        credit: AppString.fullDayCredit,
        reasonToApply: 'Production server deployment monitoring.',
      ),
      WorkedDayOffModel(
        id: '5',
        memberName: 'Bhomil Rathod',
        date: 'Sat, 07 Nov 2026',
        day: AppString.weekendDay,
        workedTime: '3h 49m',
        suggestedCredit: '0.5 day',
        credit: AppString.halfDayCredit,
        reasonToApply: 'Extra project feature implementation.',
      ),
      WorkedDayOffModel(
        id: '6',
        memberName: 'Kuldeep Singh',
        date: 'Sat, 07 Nov 2026',
        day: AppString.weekendDay,
        workedTime: '2h 41m',
        suggestedCredit: '0.5 day',
        credit: AppString.halfDayCredit,
        reasonToApply: 'Database migration and backup task.',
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
  final String reasonToApply;

  ApprovedLeaveModel({
    required this.id,
    required this.memberName,
    required this.leaveType,
    required this.dates,
    required this.days,
    required this.duration,
    required this.note,
    this.approvedBy = 'by Ketan Mehta',
    this.reasonToApply = 'Personal & family reasons',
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
        note: 'Going out of station with family.',
        reasonToApply: 'Family vacation and Christmas trip.',
      ),
      ApprovedLeaveModel(
        id: '2',
        memberName: 'Yogesh Beldar',
        leaveType: 'Annual leave',
        dates: 'Dec 15, 2026',
        days: '1',
        duration: AppString.fullDayCredit,
        note: 'Friend marriage ceremony.',
        reasonToApply: 'Attending best friend\'s wedding.',
      ),
      ApprovedLeaveModel(
        id: '3',
        memberName: 'Nilesh Paradva',
        leaveType: 'Other',
        dates: 'Oct 30, 2026',
        days: '1',
        duration: '2nd half',
        note: 'University examination.',
        reasonToApply: 'Appearing for final semester exam.',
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
  final String reasonToApply;

  RejectedLeaveModel({
    required this.id,
    required this.memberName,
    required this.leaveType,
    required this.dates,
    required this.days,
    required this.duration,
    required this.note,
    this.rejectedBy = 'by Ketan Mehta',
    this.reasonToApply = 'Short notice submission during release',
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
        note: 'Go to hometown for Diwali vacation.',
        reasonToApply: 'Hometown visit for festival celebration.',
      ),
    ];
  }
}
