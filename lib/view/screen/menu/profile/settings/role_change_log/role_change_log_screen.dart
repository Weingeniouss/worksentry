// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/role_change_log/role_change_log_controller.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/role_change_log_header.dart';
import 'widgets/role_history_card.dart';

class RoleChangeLogScreen extends StatelessWidget {
  const RoleChangeLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.isRegistered<RoleChangeLogController>()
        ? Get.find<RoleChangeLogController>()
        : Get.put(RoleChangeLogController());

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          // Top Header Bar
          RoleChangeLogHeader(),

          SizedBox(height: 20),

          // Main Content Card
          Expanded(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: RoleHistoryCard(),
            ),
          ),
        ],
      ),
    );
  }
}
