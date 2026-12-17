class TodayActivityMemberModel {
  final String memberName;
  final String statText;
  final double progress;

  TodayActivityMemberModel({
    required this.memberName,
    required this.statText,
    required this.progress,
  });

  static List<TodayActivityMemberModel> getMockTodayActivities() {
    return [
      TodayActivityMemberModel(
        memberName: 'Harsh Patel',
        statText: '1h 20m · 85%',
        progress: 0.85,
      ),
      TodayActivityMemberModel(
        memberName: 'Mahesh Vadecha',
        statText: '1h 28m · 82%',
        progress: 0.82,
      ),
      TodayActivityMemberModel(
        memberName: 'Tushar Kachariya',
        statText: '1h 13m · 70%',
        progress: 0.70,
      ),
      TodayActivityMemberModel(
        memberName: 'Smit Khalasi',
        statText: '1h 02m · 68%',
        progress: 0.68,
      ),
      TodayActivityMemberModel(
        memberName: 'Pratham Desai',
        statText: '1h 11m · 66%',
        progress: 0.66,
      ),
      TodayActivityMemberModel(
        memberName: 'Nilesh Paradva',
        statText: '1h 21m · 55%',
        progress: 0.55,
      ),
      TodayActivityMemberModel(
        memberName: 'Arpit Radadiya',
        statText: '0h 58m · 50%',
        progress: 0.50,
      ),
    ];
  }
}

class PerformerModel {
  final String name;
  final String percentage;
  final double progress;
  final bool isLeast;

  PerformerModel({
    required this.name,
    required this.percentage,
    required this.progress,
    this.isLeast = false,
  });
}
