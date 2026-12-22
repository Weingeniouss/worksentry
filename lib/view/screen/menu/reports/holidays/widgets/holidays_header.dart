// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/holidays_controller.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_header.dart';

class HolidaysHeader extends StatelessWidget {
  const HolidaysHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final HolidaysController controller = Get.find<HolidaysController>();

    return Obx(() {
      final String title = controller.selectedViewSegment.value == 1
          ? AppString.holidayCalendarTitle
          : AppString.holidaysTitle;

      return CommonHeader(
        title: title,
        showBackButton: true,
      );
    });
  }
}
