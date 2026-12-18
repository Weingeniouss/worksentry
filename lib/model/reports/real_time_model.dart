class RealTimeMemberModel {
  final String id;
  final String name;
  final String initials;
  final String status;
  final String project;
  final String task;
  final String app;

  RealTimeMemberModel({
    required this.id,
    required this.name,
    required this.initials,
    required this.status,
    required this.project,
    required this.task,
    required this.app,
  });

  static List<RealTimeMemberModel> getMockRealTimeMembers() {
    return [
      RealTimeMemberModel(
        id: '1',
        name: 'Arpit Radadiya',
        initials: 'AR',
        status: 'Active',
        project: 'Worksentry',
        task: 'Resolving issue',
        app: 'GitHub Desktop',
      ),
      RealTimeMemberModel(
        id: '2',
        name: 'Bhomil Rathod',
        initials: 'BR',
        status: 'Active',
        project: 'Worksentry',
        task: 'Resolving issue',
        app: 'Antigravity IDE',
      ),
      RealTimeMemberModel(
        id: '3',
        name: 'Fiyusha Jain',
        initials: 'FJ',
        status: 'Active',
        project: 'Worksentry',
        task: 'Instagram post making',
        app: 'Google Chrome',
      ),
      RealTimeMemberModel(
        id: '4',
        name: 'Harsh Patel',
        initials: 'HP',
        status: 'Active',
        project: 'SVGJ',
        task: 'B2C Web UI',
        app: 'Google Chrome',
      ),
      RealTimeMemberModel(
        id: '5',
        name: 'Harsh Vyas',
        initials: 'HV',
        status: 'Active',
        project: 'Worksentry',
        task: 'Test Task 4',
        app: 'Antigravity IDE',
      ),
      RealTimeMemberModel(
        id: '6',
        name: 'Het Lodariya',
        initials: 'HL',
        status: 'Active',
        project: 'TrueYou',
        task: 'Client + Pratham provide...',
        app: 'Antigravity IDE',
      ),
      RealTimeMemberModel(
        id: '7',
        name: 'Mitanshi Mehta',
        initials: 'MM',
        status: 'Active',
        project: 'Rijori',
        task: 'Meeting with client at 4:3...',
        app: 'Google Chrome',
      ),
      RealTimeMemberModel(
        id: '8',
        name: 'Nilesh Paradva',
        initials: 'NP',
        status: 'Active',
        project: 'Kwinashi',
        task: 'Product list page tailwind...',
        app: 'Antigravity IDE',
      ),
      RealTimeMemberModel(
        id: '9',
        name: 'Pooja Jariwala',
        initials: 'PJ',
        status: 'Active',
        project: 'Classic Grown',
        task: 'Add cronJobs for diamon...',
        app: 'Antigravity IDE',
      ),
      RealTimeMemberModel(
        id: '10',
        name: 'Shiwangi Agrawal',
        initials: 'SA',
        status: 'Active',
        project: 'Aurea',
        task: 'Changes according to...',
        app: 'Google Chrome',
      ),
      RealTimeMemberModel(
        id: '11',
        name: 'Shubham Hingne',
        initials: 'SH',
        status: 'Active',
        project: 'Sales & Marketing',
        task: 'Sales and Marketing',
        app: 'Google Chrome',
      ),
      RealTimeMemberModel(
        id: '12',
        name: 'Smit Khalasi',
        initials: 'SK',
        status: 'Active',
        project: 'CKNYC',
        task: 'Issue Sheet Fix',
        app: 'GitHub Desktop',
      ),
      RealTimeMemberModel(
        id: '13',
        name: 'Tushar Kachariya',
        initials: 'TK',
        status: 'Active',
        project: 'Kavera',
        task: 'Manage status and price...',
        app: 'Antigravity IDE',
      ),
      RealTimeMemberModel(
        id: '14',
        name: 'VedPrakash Pandey',
        initials: 'VP',
        status: 'Active',
        project: 'USST',
        task: 'Review Google ads...',
        app: 'Google Chrome',
      ),
      RealTimeMemberModel(
        id: '15',
        name: 'Yogesh Beldar',
        initials: 'YB',
        status: 'Active',
        project: 'Onebeat',
        task: 'Understanding Onebeat...',
        app: 'Google Chrome',
      ),
    ];
  }
}
