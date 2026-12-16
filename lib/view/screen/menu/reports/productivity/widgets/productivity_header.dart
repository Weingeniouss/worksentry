// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/productivity_report_controller.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_header.dart';

class ProductivityHeader extends StatelessWidget {
  const ProductivityHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductivityReportController controller =
        Get.find<ProductivityReportController>();

    return Obx(() {
      final String title = controller.selectedViewSegment.value == 1
          ? AppString.memberProductivityTitle
          : AppString.productivityReportTitle;

      return CommonHeader(
        title: title,
        showBackButton: true,
      );
    });
  }
}
