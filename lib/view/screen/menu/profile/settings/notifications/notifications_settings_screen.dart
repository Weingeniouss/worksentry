// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/notifications/notifications_settings_controller.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/category_defaults_card.dart';
import 'widgets/global_settings_card.dart';
import 'widgets/notifications_header.dart';

class NotificationsSettingsScreen extends StatelessWidget {
  const NotificationsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.isRegistered<NotificationsSettingsController>()
        ? Get.find<NotificationsSettingsController>()
        : Get.put(NotificationsSettingsController());

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const NotificationsHeader(),

          SizedBox(height: Get.height * 0.022),

          // Scrollable Settings Cards
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // Default Global Settings Card
                  const GlobalSettingsCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Category Defaults Card
                  const CategoryDefaultsCard(),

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
