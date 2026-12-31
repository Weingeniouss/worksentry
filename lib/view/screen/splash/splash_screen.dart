import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:worksentry/controller/ui/splash/splash_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'widgets/background_waves.dart';
import 'widgets/loading_progress_bar.dart';
import 'widgets/worksentry_logo.dart';

class SplashScreen extends StatelessWidget {
  final VoidCallback? onSplashComplete;

  const SplashScreen({super.key, this.onSplashComplete});

  @override
  Widget build(BuildContext context) {
    final SplashController controller = Get.put(SplashController());
    if (onSplashComplete != null) {
      controller.onSplashComplete = onSplashComplete;
    }

    return Scaffold(
      backgroundColor: AppColor.background,
      body: Stack(
        children: [
          // Decorative Background Waves Image
          const BackgroundWaves(),

          // Main Center Content with GetX responsive sizing
          mainCenterScreen(controller),
        ],
      ),
    );
  }
}

Widget mainCenterScreen(SplashController controller) {
  return SafeArea(
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),

          // Responsive WorkSentry Logo
          WorkSentryLogo(size: Get.width * 0.30),

          SizedBox(height: Get.height * 0.025),

          // App Name Title (Responsive font size)
          Text(
            AppString.appName,
            style: TextStyle(
              fontSize: Get.width * 0.08,
              fontWeight: FontWeight.w800,
              color: AppColor.titleText,
              letterSpacing: -0.5,
            ),
          ),

          SizedBox(height: Get.height * 0.008),

          // App Subtitle / Tagline (Responsive font size)
          Text(
            AppString.appTagline,
            style: TextStyle(
              fontSize: Get.width * 0.038,
              fontWeight: FontWeight.w400,
              color: AppColor.subtitleText,
              letterSpacing: 0.3,
            ),
          ),

          SizedBox(height: Get.height * 0.04),

          // Animated Progress Bar (Responsive width & height)
          Obx(
            () => LoadingProgressBar(
              progress: controller.progressValue.value,
              width: Get.width * 0.36,
              height: Get.height * 0.0055,
            ),
          ),

          const Spacer(),
        ],
      ),
    ),
  );
}
