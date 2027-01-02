// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/api/credential/login_api_controller.dart';
import 'package:worksentry/routes/app_routes.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> progressAnimation;
  final RxDouble progressValue = 0.0.obs;
  VoidCallback? onSplashComplete;

  @override
  void onInit() {
    super.onInit();
    _configureSystemUI();
    _checkSavedUser();
    _initAnimation();
  }

  void _configureSystemUI() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }

  Future<void> _checkSavedUser() async {
    await LoginApiController.instance.loadSavedUser();
  }

  void _initAnimation() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: animationController,
        curve: Curves.easeInOutCubic,
      ),
    )..addListener(() {
        progressValue.value = progressAnimation.value;
      });

    // Schedule animation start after initial build frame completes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      startSplashAnimation();
    });
  }

  void startSplashAnimation() {
    animationController.forward().then((_) async {
      final bool isLoggedIn = await LoginApiController.instance.loadSavedUser();
      if (isLoggedIn) {
        Get.offAllNamed(AppRoutes.mainMenu);
      } else {
        if (onSplashComplete != null) {
          onSplashComplete!();
        } else {
          Get.offAllNamed(AppRoutes.login);
        }
      }
    });
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}
