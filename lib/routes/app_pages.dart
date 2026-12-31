import 'package:get/get.dart';
import 'package:worksentry/view/screen/credential/login_screen.dart';
import 'package:worksentry/view/screen/credential/signup_screen.dart';
import 'package:worksentry/view/screen/menu/home/leave/leave_screen.dart';
import 'package:worksentry/view/screen/menu/home/leave/request_leave/request_leave_screen.dart';
import 'package:worksentry/view/screen/menu/home/manual_time/add_manual_time/add_manual_time_screen.dart';
import 'package:worksentry/view/screen/menu/home/manual_time/manual_time_screen.dart';
import 'package:worksentry/view/screen/menu/home/team_overview/team_overview_screen.dart';
import 'package:worksentry/view/screen/menu/notifications/notifications_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/attendance_settings/attendance_settings_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/email_reports/email_reports_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/notifications/notifications_settings_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/role_change_log/role_change_log_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/roles_permissions/roles_permissions_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/screenshots/screenshots_settings_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/settings_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/support_tickets/create_ticket/create_ticket_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/support_tickets/support_tickets_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/task_settings/task_settings_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/timesheets_settings/timesheets_settings_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/tracker_settings/tracker_settings_screen.dart';
import 'package:worksentry/view/screen/menu/profile/settings/workspace/workspace_screen.dart';
import 'package:worksentry/view/screen/menu/profile/workload/workload_screen.dart';
import 'package:worksentry/view/screen/menu/reports/activity_level/activity_level_screen.dart';
import 'package:worksentry/view/screen/menu/reports/apps_and_websites/apps_and_websites_screen.dart';
import 'package:worksentry/view/screen/menu/reports/breaks/add_break/add_break_screen.dart';
import 'package:worksentry/view/screen/menu/reports/breaks/breaks_screen.dart';
import 'package:worksentry/view/screen/menu/reports/designations/add_designation/add_designation_screen.dart';
import 'package:worksentry/view/screen/menu/reports/designations/designations_screen.dart';
import 'package:worksentry/view/screen/menu/reports/holidays/add_holiday/add_holiday_screen.dart';
import 'package:worksentry/view/screen/menu/reports/holidays/holidays_screen.dart';
import 'package:worksentry/view/screen/menu/reports/invoices/invoices_screen.dart';
import 'package:worksentry/view/screen/menu/reports/login_activities/login_activities_screen.dart';
import 'package:worksentry/view/screen/menu/reports/people_teams/add_person_screen.dart';
import 'package:worksentry/view/screen/menu/reports/people_teams/invite_person_screen.dart';
import 'package:worksentry/view/screen/menu/reports/people_teams/people_screen.dart';
import 'package:worksentry/view/screen/menu/reports/people_teams/teams_screen.dart';
import 'package:worksentry/view/screen/menu/reports/productivity/productivity_report_screen.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/new_project_screen.dart';
import 'package:worksentry/view/screen/menu/reports/projects/projects_screen.dart';
import 'package:worksentry/view/screen/menu/reports/real_time/real_time_screen.dart';
import 'package:worksentry/view/screen/menu/reports/screenshots/screenshots_screen.dart';
import 'package:worksentry/view/screen/menu/reports/tracked_hours/tracked_hours_screen.dart';
import 'package:worksentry/view/screen/menu/tasks/new_task/new_task_screen.dart';
import 'package:worksentry/view/screen/splash/splash_screen.dart';
import 'package:worksentry/view/utils/bottom/main_menu_screen.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = AppRoutes.splash;

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreen(
        onSplashComplete: () {
          Get.offNamed(AppRoutes.login);
        },
      ),
    ),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.signup, page: () => const SignupScreen()),
    GetPage(name: AppRoutes.mainMenu, page: () => const MainMenuScreen()),
    GetPage(name: AppRoutes.projects, page: () => const ProjectsScreen()),
    GetPage(name: AppRoutes.newProject, page: () => const NewProjectScreen()),
    GetPage(name: AppRoutes.invoices, page: () => const InvoicesScreen()),
    GetPage(name: AppRoutes.manualTime, page: () => const ManualTimeScreen()),
    GetPage(
      name: AppRoutes.addManualTime,
      page: () => const AddManualTimeScreen(),
    ),
    GetPage(name: AppRoutes.leave, page: () => const LeaveScreen()),
    GetPage(
      name: AppRoutes.requestLeave,
      page: () => const RequestLeaveScreen(),
    ),
    GetPage(
      name: AppRoutes.productivityReport,
      page: () => const ProductivityReportScreen(),
    ),
    GetPage(
      name: AppRoutes.trackedHours,
      page: () => const TrackedHoursScreen(),
    ),
    GetPage(
      name: AppRoutes.activityLevelReport,
      page: () => const ActivityLevelScreen(),
    ),
    GetPage(
      name: AppRoutes.appsAndWebsitesReport,
      page: () => const AppsAndWebsitesScreen(),
    ),
    GetPage(
      name: AppRoutes.loginActivitiesReport,
      page: () => const LoginActivitiesScreen(),
    ),
    GetPage(
      name: AppRoutes.screenshotsReport,
      page: () => const ScreenshotsScreen(),
    ),
    GetPage(
      name: AppRoutes.designations,
      page: () => const DesignationsScreen(),
    ),
    GetPage(
      name: AppRoutes.addDesignation,
      page: () => const AddDesignationScreen(),
    ),
    GetPage(name: AppRoutes.breaks, page: () => const BreaksScreen()),
    GetPage(name: AppRoutes.addBreak, page: () => const AddBreakScreen()),
    GetPage(
      name: AppRoutes.supportTickets,
      page: () => const SupportTicketsScreen(),
    ),
    GetPage(
      name: AppRoutes.createTicket,
      page: () => const CreateTicketScreen(),
    ),
    GetPage(name: AppRoutes.holidays, page: () => const HolidaysScreen()),
    GetPage(name: AppRoutes.addHoliday, page: () => const AddHolidayScreen()),
    GetPage(name: AppRoutes.people, page: () => const PeopleScreen()),
    GetPage(
      name: AppRoutes.invitePerson,
      page: () => const InvitePersonScreen(),
    ),
    GetPage(name: AppRoutes.addPerson, page: () => const AddPersonScreen()),
    GetPage(name: AppRoutes.teams, page: () => const TeamsScreen()),
    GetPage(
      name: AppRoutes.teamOverview,
      page: () => const TeamOverviewScreen(),
    ),
    GetPage(name: AppRoutes.newTask, page: () => const NewTaskScreen()),
    GetPage(name: AppRoutes.workload, page: () => const WorkloadScreen()),
    GetPage(name: AppRoutes.realTime, page: () => const RealTimeScreen()),
    GetPage(name: AppRoutes.settings, page: () => const SettingsScreen()),
    GetPage(name: AppRoutes.workspace, page: () => const WorkspaceScreen()),
    GetPage(
      name: AppRoutes.roleChangeLog,
      page: () => const RoleChangeLogScreen(),
    ),
    GetPage(
      name: AppRoutes.rolesAndPermissions,
      page: () => const RolesPermissionsScreen(),
    ),
    GetPage(
      name: AppRoutes.notificationsSettings,
      page: () => const NotificationsSettingsScreen(),
    ),
    GetPage(
      name: AppRoutes.emailReports,
      page: () => const EmailReportsScreen(),
    ),
    GetPage(
      name: AppRoutes.screenshotsSettings,
      page: () => const ScreenshotsSettingsScreen(),
    ),
    GetPage(
      name: AppRoutes.attendanceSettings,
      page: () => const AttendanceSettingsScreen(),
    ),
    GetPage(
      name: AppRoutes.timesheetsSettings,
      page: () => const TimesheetsSettingsScreen(),
    ),
    GetPage(
      name: AppRoutes.trackerSettings,
      page: () => const TrackerSettingsScreen(),
    ),
    GetPage(
      name: AppRoutes.taskSettings,
      page: () => const TaskSettingsScreen(),
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsScreen(),
    ),
  ];
}
