// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/support_tickets_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/empty_tickets_card.dart';
import 'widgets/support_info_card.dart';
import 'widgets/support_tickets_header.dart';

class SupportTicketsScreen extends StatelessWidget {
  const SupportTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SupportTicketsController controller =
        Get.isRegistered<SupportTicketsController>()
            ? Get.find<SupportTicketsController>()
            : Get.put(SupportTicketsController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const SupportTicketsHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildTicketsContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildTicketsContent(
    ThemeController themeController,
    SupportTicketsController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Input Bar Container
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
                  hintText: AppString.searchSupportTicketsHint,
                  hintStyle: TextStyle(
                    fontSize: 14,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: AppColor.getInputHintColor(isDark),
                    size: 22,
                  ),
                  suffixIcon: Icon(
                    Icons.tune_rounded,
                    color: AppColor.getLabelTextColor(isDark),
                    size: 20,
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

          const SizedBox(height: 16),

          // + Create Ticket Primary Button
          CommonButton(
            text: AppString.createTicketBtn,
            onPressed: controller.onCreateTicket,
          ),

          const SizedBox(height: 20),

          // Empty Tickets Card
          const EmptyTicketsCard(),

          const SizedBox(height: 20),

          // 24/7 Support Info Card
          const SupportInfoCard(),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
