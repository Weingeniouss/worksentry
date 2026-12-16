// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/activity_level_controller.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_header.dart';

class ActivityLevelHeader extends StatelessWidget {
  const ActivityLevelHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final ActivityLevelController controller = Get.find<ActivityLevelController>();

    return Obx(() {
      final String title = controller.selectedViewSegment.value == 1
          ? AppString.activityByMemberTitle
          : AppString.activityByProjectTitle;

      return CommonHeader(
        title: title,
        showBackButton: true,
      );
    });
  }
}
