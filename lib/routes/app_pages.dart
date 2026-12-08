import 'package:get/get.dart';
import 'package:worksentry/view/screen/credential/login_screen.dart';
import 'package:worksentry/view/screen/credential/signup_screen.dart';
import 'package:worksentry/view/screen/menu/home/leave/leave_screen.dart';
import 'package:worksentry/view/screen/menu/home/manual_time/add_manual_time/add_manual_time_screen.dart';
import 'package:worksentry/view/screen/menu/home/manual_time/manual_time_screen.dart';
import 'package:worksentry/view/screen/menu/profile/invoices/invoices_screen.dart';
import 'package:worksentry/view/screen/menu/profile/projects/new_project/new_project_screen.dart';
import 'package:worksentry/view/screen/menu/profile/projects/projects_screen.dart';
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
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupScreen(),
    ),
    GetPage(
      name: AppRoutes.mainMenu,
      page: () => const MainMenuScreen(),
    ),
    GetPage(
      name: AppRoutes.projects,
      page: () => const ProjectsScreen(),
    ),
    GetPage(
      name: AppRoutes.newProject,
      page: () => const NewProjectScreen(),
    ),
    GetPage(
      name: AppRoutes.invoices,
      page: () => const InvoicesScreen(),
    ),
    GetPage(
      name: AppRoutes.manualTime,
      page: () => const ManualTimeScreen(),
    ),
    GetPage(
      name: AppRoutes.addManualTime,
      page: () => const AddManualTimeScreen(),
    ),
    GetPage(
      name: AppRoutes.leave,
      page: () => const LeaveScreen(),
    ),
  ];
}
