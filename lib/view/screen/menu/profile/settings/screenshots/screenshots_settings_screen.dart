// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/screenshots/screenshots_settings_controller.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/capture_settings_card.dart';
import 'widgets/screenshots_permissions_card.dart';
import 'widgets/screenshots_settings_header.dart';

class ScreenshotsSettingsScreen extends StatelessWidget {
  const ScreenshotsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.isRegistered<ScreenshotsSettingsController>()
        ? Get.find<ScreenshotsSettingsController>()
        : Get.put(ScreenshotsSettingsController());

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const ScreenshotsSettingsHeader(),

          SizedBox(height: Get.height * 0.022),

          // Scrollable Settings Cards
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // Card 1: Capture Settings Card
                  const CaptureSettingsCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Card 2: Permissions Card
                  const ScreenshotsPermissionsCard(),

                  SizedBox(height: Get.height * 0.022),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
