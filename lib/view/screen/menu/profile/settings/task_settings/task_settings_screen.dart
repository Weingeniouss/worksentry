// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/task_settings/task_settings_controller.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/task_settings_header.dart';
import 'widgets/task_statuses_card.dart';

class TaskSettingsScreen extends StatelessWidget {
  const TaskSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.isRegistered<TaskSettingsController>()
        ? Get.find<TaskSettingsController>()
        : Get.put(TaskSettingsController());

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const TaskSettingsHeader(),

          SizedBox(height: Get.height * 0.022),

          // Scrollable Task Statuses Card
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  const TaskStatusesCard(),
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
