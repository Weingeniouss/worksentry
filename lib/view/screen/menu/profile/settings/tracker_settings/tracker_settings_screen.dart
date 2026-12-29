// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/tracker_settings/tracker_settings_controller.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/desktop_app_card.dart';
import 'widgets/popup_alerts_card.dart';
import 'widgets/tracker_settings_header.dart';

class TrackerSettingsScreen extends StatelessWidget {
  const TrackerSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.isRegistered<TrackerSettingsController>()
        ? Get.find<TrackerSettingsController>()
        : Get.put(TrackerSettingsController());

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const TrackerSettingsHeader(),

          SizedBox(height: Get.height * 0.022),

          // Scrollable Settings Cards
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // Card 1: Desktop App Card
                  const DesktopAppCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Card 2: Pop-up Alerts Card
                  const PopupAlertsCard(),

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
