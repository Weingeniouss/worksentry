import 'package:worksentry/view/utils/app_string.dart';

class TaskModel {
  final String id;
  final String code;
  final String projectName;
  final String title;
  final String status; // In Progress, Open, Hold, Completed, Blocked
  final String priority; // None, Low, Medium, High
  final String date; // Date or Unscheduled
  final String assigneeInitials;

  TaskModel({
    required this.id,
    required this.code,
    required this.projectName,
    required this.title,
    required this.status,
    required this.priority,
    required this.date,
    required this.assigneeInitials,
  });
}

class TaskGroupModel {
  final String groupName;
  final int count;
  final List<TaskModel> tasks;

  TaskGroupModel({
    required this.groupName,
    required this.count,
    required this.tasks,
  });

  static List<TaskGroupModel> getMockTaskGroups() {
    return [
      TaskGroupModel(
        groupName: 'Orlove Diamonds',
        count: 3,
        tasks: [
          TaskModel(
            id: '1',
            code: 'OD-T3',
            projectName: 'Orlove Diamonds',
            title: 'Documentation',
            status: AppString.inProgressStatus,
            priority: 'None',
            date: '31 Dec 2026',
            assigneeInitials: 'MM',
          ),
          TaskModel(
            id: '2',
            code: 'OD-T2',
            projectName: 'Orlove Diamonds',
            title: 'Discussion with WT team',
            status: AppString.inProgressStatus,
            priority: 'None',
            date: '31 Dec 2026',
            assigneeInitials: 'MM',
          ),
          TaskModel(
            id: '3',
            code: 'OD-T1',
            projectName: 'Orlove Diamonds',
            title: 'Interaction with client’s team',
            status: AppString.inProgressStatus,
            priority: 'None',
            date: '31 Dec 2026',
            assigneeInitials: 'MM',
          ),
        ],
      ),
      TaskGroupModel(
        groupName: 'Jhunjhunwala',
        count: 3,
        tasks: [
          TaskModel(
            id: '4',
            code: 'JJD-T3',
            projectName: 'Jhunjhunwala',
            title: 'Documentation',
            status: AppString.inProgressStatus,
            priority: 'None',
            date: '31 Dec 2026',
            assigneeInitials: 'MM',
          ),
          TaskModel(
            id: '5',
            code: 'JJD-T2',
            projectName: 'Jhunjhunwala',
            title: 'Discussion with WT team',
            status: 'Open',
            priority: 'None',
            date: '31 Dec 2026',
            assigneeInitials: 'MM',
          ),
          TaskModel(
            id: '6',
            code: 'JJD-T1',
            projectName: 'Jhunjhunwala',
            title: 'Interaction with client’s team',
            status: AppString.inProgressStatus,
            priority: 'None',
            date: '31 Dec 2026',
            assigneeInitials: 'MM',
          ),
        ],
      ),
      TaskGroupModel(
        groupName: 'Kohira',
        count: 6,
        tasks: [
          TaskModel(
            id: '7',
            code: 'KOHI-T91',
            projectName: 'Kohira',
            title: 'manage Abandoned Cart module with template manage',
            status: AppString.holdStatus,
            priority: 'Medium',
            date: '04 Dec 2026',
            assigneeInitials: 'KS',
          ),
          TaskModel(
            id: '8',
            code: 'KOHI-T77',
            projectName: 'Kohira',
            title: 'suspended jewelry delete in merchant center',
            status: 'Open',
            priority: 'High',
            date: '04 Dec 2026',
            assigneeInitials: 'KS',
          ),
          TaskModel(
            id: '9',
            code: 'KOHI-T7',
            projectName: 'Kohira',
            title: 'Documentation',
            status: 'Open',
            priority: 'None',
            date: '31 Dec 2026',
            assigneeInitials: 'MM',
          ),
          TaskModel(
            id: '10',
            code: 'KOHI-T6',
            projectName: 'Kohira',
            title: 'Discussion with WT team',
            status: 'Open',
            priority: 'None',
            date: '31 Dec 2026',
            assigneeInitials: 'MM',
          ),
          TaskModel(
            id: '11',
            code: 'KOHI-T5',
            projectName: 'Kohira',
            title: 'Interaction with client’s team',
            status: AppString.inProgressStatus,
            priority: 'None',
            date: '31 Dec 2026',
            assigneeInitials: 'MM',
          ),
          TaskModel(
            id: '12',
            code: 'KOHI-T1',
            projectName: 'Kohira',
            title: 'Need to add UPI Mandate payment option in 0.5+9 Plan',
            status: AppString.holdStatus,
            priority: 'Medium',
            date: '04 Dec 2026',
            assigneeInitials: 'KS',
          ),
        ],
      ),
      TaskGroupModel(
        groupName: 'Classic Grown',
        count: 4,
        tasks: [
          TaskModel(
            id: '13',
            code: 'CG-T18',
            projectName: 'Classic Grown',
            title: 'Figure out price different issue',
            status: AppString.inProgressStatus,
            priority: 'None',
            date: '04 Dec 2026',
            assigneeInitials: 'PJ',
          ),
          TaskModel(
            id: '14',
            code: 'CG-T7',
            projectName: 'Classic Grown',
            title: 'Documentation',
            status: 'Open',
            priority: 'None',
            date: '31 Dec 2026',
            assigneeInitials: 'MM',
          ),
          TaskModel(
            id: '15',
            code: 'CG-T6',
            projectName: 'Classic Grown',
            title: 'Discussion with WT team',
            status: 'Open',
            priority: 'None',
            date: '31 Dec 2026',
            assigneeInitials: 'MM',
          ),
        ],
      ),
      TaskGroupModel(
        groupName: 'Unscheduled & Blocked Tasks',
        count: 2,
        tasks: [
          TaskModel(
            id: '17',
            code: 'UB-T1',
            projectName: 'Orlove Diamonds',
            title: 'Initial brief review and estimate',
            status: AppString.openStatus,
            priority: 'Low',
            date: AppString.unscheduled,
            assigneeInitials: 'AR',
          ),
          TaskModel(
            id: '18',
            code: 'UB-T2',
            projectName: 'Kohira',
            title: 'API integration blocked by third party key',
            status: AppString.blocked,
            priority: 'High',
            date: '31 Dec 2026',
            assigneeInitials: 'KS',
          ),
        ],
      ),
    ];
  }
}
