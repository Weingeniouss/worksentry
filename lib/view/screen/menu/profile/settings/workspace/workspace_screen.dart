// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/workspace/workspace_controller.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/workspace_activity_colors_card.dart';
import 'widgets/workspace_header.dart';
import 'widgets/workspace_permissions_card.dart';
import 'widgets/workspace_timezone_card.dart';

class WorkspaceScreen extends StatelessWidget {
  const WorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.isRegistered<WorkspaceController>()
        ? Get.find<WorkspaceController>()
        : Get.put(WorkspaceController());

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const WorkspaceHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Section
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  // Card 1: Permissions
                  WorkspacePermissionsCard(),

                  SizedBox(height: 16),

                  // Card 2: Activity Colors
                  WorkspaceActivityColorsCard(),

                  SizedBox(height: 16),

                  // Card 3: Time Zone
                  WorkspaceTimezoneCard(),

                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
