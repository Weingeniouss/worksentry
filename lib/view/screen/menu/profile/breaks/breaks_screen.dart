// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/breaks_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/home/leave/widgets/search_with_download_bar.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/break_card.dart';
import 'widgets/breaks_header.dart';
import 'widgets/breaks_pagination_card.dart';

class BreaksScreen extends StatelessWidget {
  const BreaksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final BreaksController controller = Get.isRegistered<BreaksController>()
        ? Get.find<BreaksController>()
        : Get.put(BreaksController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const BreaksHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildBreaksContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildBreaksContent(
    ThemeController themeController,
    BreaksController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // + Add Break Primary Button
          CommonButton(
            text: AppString.addBreakBtn,
            onPressed: controller.onAddBreak,
          ),

          const SizedBox(height: 16),

          // Search Bar with Download Icon
          SearchWithDownloadBar(
            hintText: AppString.searchBreaksHint,
            searchController: controller.searchController,
            onFilterTap: controller.onFilterTap,
            onDownloadTap: controller.onDownloadTap,
          ),

          const SizedBox(height: 20),

          // Break Cards List
          Obx(() {
            final items = controller.filteredBreaks;
            return Column(
              children: items.map<Widget>((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: BreakCard(
                    item: item,
                    onTap: () => controller.onBreakTap(item),
                  ),
                );
              }).toList(),
            );
          }),

          const SizedBox(height: 6),

          // Pagination Card at Bottom
          const BreaksPaginationCard(),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
