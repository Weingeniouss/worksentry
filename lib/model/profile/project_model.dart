class ProjectModel {
  final String id;
  final String name;
  final String timeTrackedToday;
  final String shareOfTrackedTime;

  ProjectModel({
    required this.id,
    required this.name,
    required this.timeTrackedToday,
    required this.shareOfTrackedTime,
  });

  static List<ProjectModel> getMockProjects() {
    return [
      ProjectModel(
        id: '1',
        name: 'USST',
        timeTrackedToday: '3h 00m',
        shareOfTrackedTime: '12%',
      ),
      ProjectModel(
        id: '2',
        name: 'TrueYou',
        timeTrackedToday: '2h 39m',
        shareOfTrackedTime: '11%',
      ),
      ProjectModel(
        id: '3',
        name: 'CKNYC',
        timeTrackedToday: '2h 25m',
        shareOfTrackedTime: '10%',
      ),
      ProjectModel(
        id: '4',
        name: 'Weingenious',
        timeTrackedToday: '1h 37m',
        shareOfTrackedTime: '6%',
      ),
      ProjectModel(
        id: '5',
        name: 'Ashth',
        timeTrackedToday: '1h 32m',
        shareOfTrackedTime: '6%',
      ),
      ProjectModel(
        id: '6',
        name: 'Azzure',
        timeTrackedToday: '1h 31m',
        shareOfTrackedTime: '6%',
      ),
    ];
  }
}
