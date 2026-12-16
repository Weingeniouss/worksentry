// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/tracked_hours_controller.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_header.dart';

class TrackedHoursHeader extends StatelessWidget {
  const TrackedHoursHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final TrackedHoursController controller = Get.find<TrackedHoursController>();

    return Obx(() {
      final String title = controller.selectedViewSegment.value == 1
          ? AppString.trackedAmountTitle
          : AppString.trackedHoursTitle;

      return CommonHeader(
        title: title,
        showBackButton: true,
      );
    });
  }
}
