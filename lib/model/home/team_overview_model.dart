class TodayActivityMemberModel {
  final String memberName;
  final String inTime;
  final String logged;
  final String billable;
  final String amount;
  final String productive;
  final String nonProductive;
  final String inactive;

  TodayActivityMemberModel({
    required this.memberName,
    required this.inTime,
    required this.logged,
    required this.billable,
    required this.amount,
    required this.productive,
    required this.nonProductive,
    required this.inactive,
  });

  static List<TodayActivityMemberModel> getMockTodayActivities() {
    return [
      TodayActivityMemberModel(
        memberName: 'Kuldeep Singh',
        inTime: '09:59',
        logged: '1h 22m',
        billable: '1h 22m',
        amount: '₹0.00',
        productive: '88%',
        nonProductive: '0%',
        inactive: '0%',
      ),
      TodayActivityMemberModel(
        memberName: 'Mahesh Vadecha',
        inTime: '09:59',
        logged: '1h 21m',
        billable: '1h 10m',
        amount: '₹0.00',
        productive: '76%',
        nonProductive: '0%',
        inactive: '0%',
      ),
      TodayActivityMemberModel(
        memberName: 'Tushar Kachariya',
        inTime: '10:04',
        logged: '1h 17m',
        billable: '1h 06m',
        amount: '₹0.00',
        productive: '67%',
        nonProductive: '0%',
        inactive: '—',
      ),
      TodayActivityMemberModel(
        memberName: 'Shubham Hingne',
        inTime: '10:06',
        logged: '1h 20m',
        billable: '1h 08m',
        amount: '₹0.00',
        productive: '0%',
        nonProductive: '0%',
        inactive: '11%',
      ),
      TodayActivityMemberModel(
        memberName: 'Ketan Mehta',
        inTime: 'Absent',
        logged: '—',
        billable: '—',
        amount: '—',
        productive: '—',
        nonProductive: '—',
        inactive: '—',
      ),
      TodayActivityMemberModel(
        memberName: 'Khemesh Soni',
        inTime: 'Absent',
        logged: '—',
        billable: '—',
        amount: '—',
        productive: '—',
        nonProductive: '—',
        inactive: '—',
      ),
    ];
  }
}

class PerformerModel {
  final String name;
  final String percentage;

  PerformerModel({required this.name, required this.percentage});
}
