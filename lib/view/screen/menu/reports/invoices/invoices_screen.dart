// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/invoices/invoices_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/empty_invoices_card.dart';
import 'widgets/invoices_header.dart';
import 'widgets/invoices_metrics_grid.dart';

class InvoicesScreen extends StatelessWidget {
  const InvoicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final InvoicesController controller = Get.isRegistered<InvoicesController>()
        ? Get.find<InvoicesController>()
        : Get.put(InvoicesController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const InvoicesHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Body
          Expanded(child: _buildInvoicesContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildInvoicesContent(
    ThemeController themeController,
    InvoicesController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 2x2 Summary Metrics Grid
          const InvoicesMetricsGrid(),

          const SizedBox(height: 20),

          // Search Field Container
          Obx(() {
            final bool isDark = themeController.isDarkMode.value;
            return Container(
              decoration: BoxDecoration(
                color: AppColor.getInputFillColor(isDark),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColor.getInputBorderColor(isDark),
                  width: 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isDark
                        ? Colors.black.withValues(alpha: 0.2)
                        : Colors.black.withValues(alpha: 0.02),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: controller.searchController,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColor.getTitleTextColor(isDark),
                ),
                decoration: InputDecoration(
                  hintText: AppString.searchInvoiceHint,
                  hintStyle: TextStyle(
                    fontSize: 14,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: AppColor.getInputHintColor(isDark),
                    size: 22,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      Icons.tune_rounded,
                      color: AppColor.getLabelTextColor(isDark),
                      size: 20,
                    ),
                    onPressed: controller.onFilterTap,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
            );
          }),

          const SizedBox(height: 20),

          // Empty Invoices State Card
          const EmptyInvoicesCard(),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
