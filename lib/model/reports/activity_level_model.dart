class ActivityByProjectModel {
  final String id;
  final String memberName;
  final String projectName;
  final String averagePercentage;

  ActivityByProjectModel({
    required this.id,
    required this.memberName,
    required this.projectName,
    required this.averagePercentage,
  });

  static List<ActivityByProjectModel> getMockActivityByProjects() {
    return [
      ActivityByProjectModel(
        id: '1',
        memberName: 'Arpit Radadiya',
        projectName: 'USST',
        averagePercentage: '59.35%',
      ),
      ActivityByProjectModel(
        id: '2',
        memberName: 'Arpit Radadiya',
        projectName: 'Veer Diamond',
        averagePercentage: '39.20%',
      ),
      ActivityByProjectModel(
        id: '3',
        memberName: 'Bhomil Rathod',
        projectName: 'SVGJ',
        averagePercentage: '41.70%',
      ),
      ActivityByProjectModel(
        id: '4',
        memberName: 'Bhomil Rathod',
        projectName: 'Worksentry',
        averagePercentage: '18.46%',
      ),
      ActivityByProjectModel(
        id: '5',
        memberName: 'Fiyusha Jain',
        projectName: 'Weingenious',
        averagePercentage: '42.04%',
      ),
      ActivityByProjectModel(
        id: '6',
        memberName: 'Fiyusha Jain',
        projectName: 'Ratna',
        averagePercentage: '42.53%',
      ),
      ActivityByProjectModel(
        id: '7',
        memberName: 'Harsh Patel',
        projectName: 'Weingenious',
        averagePercentage: '70.87%',
      ),
      ActivityByProjectModel(
        id: '8',
        memberName: 'Harsh Patel',
        projectName: 'Worksentry',
        averagePercentage: '46.20%',
      ),
      ActivityByProjectModel(
        id: '9',
        memberName: 'Harsh Vyas',
        projectName: 'Goyam Exports',
        averagePercentage: '54.32%',
      ),
      ActivityByProjectModel(
        id: '10',
        memberName: 'Het Lodariya',
        projectName: 'TrueYou',
        averagePercentage: '34.41%',
      ),
    ];
  }
}

class ActivityByMemberModel {
  final String id;
  final String memberName;
  final String averagePercentage;

  ActivityByMemberModel({
    required this.id,
    required this.memberName,
    required this.averagePercentage,
  });

  static List<ActivityByMemberModel> getMockActivityByMembers() {
    return [
      ActivityByMemberModel(
        id: '1',
        memberName: 'Arpit Radadiya',
        averagePercentage: '54.31%',
      ),
      ActivityByMemberModel(
        id: '2',
        memberName: 'Bhomil Rathod',
        averagePercentage: '49.08%',
      ),
      ActivityByMemberModel(
        id: '3',
        memberName: 'Fiyusha Jain',
        averagePercentage: '42.33%',
      ),
      ActivityByMemberModel(
        id: '4',
        memberName: 'Harsh Patel',
        averagePercentage: '89.35%',
      ),
      ActivityByMemberModel(
        id: '5',
        memberName: 'Harsh Vyas',
        averagePercentage: '54.32%',
      ),
      ActivityByMemberModel(
        id: '6',
        memberName: 'Het Lodariya',
        averagePercentage: '34.41%',
      ),
      ActivityByMemberModel(
        id: '7',
        memberName: 'Kuldeep Singh',
        averagePercentage: '80.21%',
      ),
      ActivityByMemberModel(
        id: '8',
        memberName: 'Mahesh Vadecha',
        averagePercentage: '84.71%',
      ),
      ActivityByMemberModel(
        id: '9',
        memberName: 'Mitanshi Mehta',
        averagePercentage: '82.62%',
      ),
      ActivityByMemberModel(
        id: '10',
        memberName: 'Namrata Rathod',
        averagePercentage: '58.33%',
      ),
    ];
  }
}
