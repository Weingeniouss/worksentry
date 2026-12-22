class PermissionItemModel {
  final String id;
  final String title;
  final String scope;
  final String? badgeText;
  final bool isBadgeWarning;
  final bool isBadgeBlue;
  final bool isEnabled;

  PermissionItemModel({
    required this.id,
    required this.title,
    required this.scope,
    this.badgeText,
    this.isBadgeWarning = false,
    this.isBadgeBlue = false,
    required this.isEnabled,
  });

  PermissionItemModel copyWith({
    bool? isEnabled,
    String? scope,
  }) {
    return PermissionItemModel(
      id: id,
      title: title,
      scope: scope ?? this.scope,
      badgeText: badgeText,
      isBadgeWarning: isBadgeWarning,
      isBadgeBlue: isBadgeBlue,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}

class PermissionGroupModel {
  final String id;
  final String title;
  final int enabledCount;
  final int totalCount;
  final bool isExpanded;
  final List<PermissionItemModel> items;

  PermissionGroupModel({
    required this.id,
    required this.title,
    required this.enabledCount,
    required this.totalCount,
    this.isExpanded = true,
    required this.items,
  });

  PermissionGroupModel copyWith({
    bool? isExpanded,
    int? enabledCount,
    List<PermissionItemModel>? items,
  }) {
    return PermissionGroupModel(
      id: id,
      title: title,
      enabledCount: enabledCount ?? this.enabledCount,
      totalCount: totalCount,
      isExpanded: isExpanded ?? this.isExpanded,
      items: items ?? this.items,
    );
  }

  static List<PermissionGroupModel> getMockPermissionGroups() {
    return [
      PermissionGroupModel(
        id: '1',
        title: 'Dashboard',
        enabledCount: 1,
        totalCount: 1,
        items: [
          PermissionItemModel(
            id: '1-1',
            title: 'See the dashboard',
            scope: 'Everyone',
            isEnabled: true,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '2',
        title: 'Timesheet',
        enabledCount: 2,
        totalCount: 2,
        items: [
          PermissionItemModel(
            id: '2-1',
            title: 'See timesheets',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '2-2',
            title: 'Export timesheets',
            scope: 'Everyone',
            isEnabled: true,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '3',
        title: 'Attendance',
        enabledCount: 3,
        totalCount: 3,
        items: [
          PermissionItemModel(
            id: '3-1',
            title: 'See attendance',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '3-2',
            title: 'Correct someone\'s attendance',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '3-3',
            title: 'See login activities',
            scope: 'Everyone',
            isEnabled: true,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '4',
        title: 'Activity',
        enabledCount: 1,
        totalCount: 1,
        items: [
          PermissionItemModel(
            id: '4-1',
            title: 'See activity level and app/URL usage',
            scope: 'Everyone',
            isEnabled: true,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '5',
        title: 'Screenshots',
        enabledCount: 2,
        totalCount: 3,
        items: [
          PermissionItemModel(
            id: '5-1',
            title: 'See screenshots',
            scope: 'Everyone',
            badgeText: 'Email code',
            isBadgeWarning: true,
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '5-2',
            title: 'Download screenshots or ZIP',
            scope: 'Everyone',
            badgeText: 'Email code • Privacy dependent',
            isBadgeWarning: true,
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '5-3',
            title: 'Delete screenshots',
            scope: 'Disabled',
            badgeText: 'Email code • Privacy dependent',
            isBadgeWarning: true,
            isEnabled: false,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '6',
        title: 'Real time',
        enabledCount: 3,
        totalCount: 4,
        items: [
          PermissionItemModel(
            id: '6-1',
            title: 'See the Real Time page',
            scope: 'Everyone',
            badgeText: 'Email code',
            isBadgeWarning: true,
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '6-2',
            title: 'Take an on-demand screenshot',
            scope: 'Everyone',
            badgeText: 'Email code',
            isBadgeWarning: true,
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '6-3',
            title: 'Watch a live screen',
            scope: 'Everyone',
            badgeText: 'Email code',
            isBadgeWarning: true,
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '6-4',
            title: 'Record a live screen and download it',
            scope: 'Disabled',
            badgeText: 'Email code',
            isBadgeWarning: true,
            isEnabled: false,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '7',
        title: 'Reports',
        enabledCount: 2,
        totalCount: 5,
        items: [
          PermissionItemModel(
            id: '7-1',
            title: 'See reports and analytics',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '7-2',
            title: 'Export reports',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '7-3',
            title: 'See team productivity: productive, neutral and inactive time',
            scope: 'Disabled',
            badgeText: 'Changed from default',
            isBadgeBlue: true,
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '7-4',
            title: 'See revenue: invoiced and collected by month, client and project',
            scope: 'Disabled',
            badgeText: 'Changed from default',
            isBadgeBlue: true,
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '7-5',
            title: 'See profitability: billed, cost, profit and margin',
            scope: 'Disabled',
            badgeText: 'Changed from default',
            isBadgeBlue: true,
            isEnabled: false,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '8',
        title: 'Workload',
        enabledCount: 0,
        totalCount: 1,
        items: [
          PermissionItemModel(
            id: '8-1',
            title: 'See workload: capacity, allocation and utilization',
            scope: 'Disabled',
            badgeText: 'Changed from default',
            isBadgeBlue: true,
            isEnabled: false,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '9',
        title: 'Projects',
        enabledCount: 6,
        totalCount: 7,
        items: [
          PermissionItemModel(
            id: '9-1',
            title: 'See projects',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '9-2',
            title: 'Create projects',
            scope: 'Enabled',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '9-3',
            title: 'Edit projects',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '9-4',
            title: 'Delete projects',
            scope: 'Disabled',
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '9-5',
            title: 'Add or remove project members',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '9-6',
            title: 'Choose project managers',
            scope: 'Enabled',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '9-7',
            title: 'See budget, rates, cost and profit',
            scope: 'Everyone',
            isEnabled: true,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '10',
        title: 'Tasks',
        enabledCount: 5,
        totalCount: 5,
        items: [
          PermissionItemModel(
            id: '10-1',
            title: 'See tasks',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '10-2',
            title: 'Create tasks',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '10-3',
            title: 'Edit tasks',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '10-4',
            title: 'Delete tasks',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '10-5',
            title: 'Assign tasks to people',
            scope: 'Everyone',
            isEnabled: true,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '11',
        title: 'Teams',
        enabledCount: 2,
        totalCount: 2,
        items: [
          PermissionItemModel(
            id: '11-1',
            title: 'See teams',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '11-2',
            title: 'Create, edit, delete teams; move members',
            scope: 'Enabled',
            isEnabled: true,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '12',
        title: 'People',
        enabledCount: 6,
        totalCount: 7,
        items: [
          PermissionItemModel(
            id: '12-1',
            title: 'See the employee list',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '12-2',
            title: 'Invite or add employees (seat limit checked)',
            scope: 'Enabled',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '12-3',
            title: 'Edit employee details',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '12-4',
            title: 'Deactivate or reactivate employees',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '12-5',
            title: 'Delete employees',
            scope: 'Disabled',
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '12-6',
            title: 'Change someone\'s role',
            scope: 'Enabled',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '12-7',
            title: 'See HR profile details (family, education, assets)',
            scope: 'Everyone',
            isEnabled: true,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '13',
        title: 'Time approvals',
        enabledCount: 3,
        totalCount: 5,
        items: [
          PermissionItemModel(
            id: '13-1',
            title: 'Approve or reject manual time',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '13-2',
            title: 'Approve or reject idle time',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '13-3',
            title: 'Add or edit manual time for someone else',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '13-4',
            title: 'Approve or reject submitted timesheets',
            scope: 'Disabled',
            badgeText: 'Changed from default',
            isBadgeBlue: true,
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '13-5',
            title: 'Reopen an approved timesheet',
            scope: 'Disabled',
            isEnabled: false,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '14',
        title: 'Leave',
        enabledCount: 4,
        totalCount: 4,
        items: [
          PermissionItemModel(
            id: '14-1',
            title: 'See leave requests and leave report',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '14-2',
            title: 'Approve or reject leave',
            scope: 'Everyone',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '14-3',
            title: 'Manage company holidays',
            scope: 'Enabled',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '14-4',
            title: 'Manage break types and rules',
            scope: 'Enabled',
            isEnabled: true,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '15',
        title: 'Settings',
        enabledCount: 1,
        totalCount: 7,
        items: [
          PermissionItemModel(
            id: '15-1',
            title: 'Tracking settings (screenshots, interval, blur, idle)',
            scope: 'Disabled',
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '15-2',
            title: 'Productive / non-productive app lists',
            scope: 'Disabled',
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '15-3',
            title: 'Company profile, timezone, currency',
            scope: 'Disabled',
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '15-4',
            title: 'Attendance rules',
            scope: 'Disabled',
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '15-5',
            title: 'Task settings',
            scope: 'Disabled',
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '15-6',
            title: 'Departments and designations',
            scope: 'Enabled',
            isEnabled: true,
          ),
          PermissionItemModel(
            id: '15-7',
            title: 'Daily report email',
            scope: 'Disabled',
            isEnabled: false,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '16',
        title: 'Support',
        enabledCount: 1,
        totalCount: 1,
        items: [
          PermissionItemModel(
            id: '16-1',
            title: 'Raise and follow support tickets',
            scope: 'Enabled',
            isEnabled: true,
          ),
        ],
      ),
      PermissionGroupModel(
        id: '17',
        title: 'Client billing',
        enabledCount: 0,
        totalCount: 6,
        items: [
          PermissionItemModel(
            id: '17-1',
            title: 'See clients and their billing details',
            scope: 'Disabled',
            badgeText: 'Changed from default',
            isBadgeBlue: true,
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '17-2',
            title: 'Add, edit and archive clients',
            scope: 'Disabled',
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '17-3',
            title: 'Change the hours billed to a client',
            scope: 'Disabled',
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '17-4',
            title: 'See client invoices',
            scope: 'Disabled',
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '17-5',
            title: 'Create, issue and void client invoices',
            scope: 'Disabled',
            isEnabled: false,
          ),
          PermissionItemModel(
            id: '17-6',
            title: 'Record client payments',
            scope: 'Disabled',
            isEnabled: false,
          ),
        ],
      ),
    ];
  }
}
