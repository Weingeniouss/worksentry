// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/designations_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/home/leave/widgets/search_with_download_bar.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/designation_card.dart';
import 'widgets/designations_header.dart';
import 'widgets/designations_pagination_card.dart';

class DesignationsScreen extends StatelessWidget {
  const DesignationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DesignationsController controller =
        Get.isRegistered<DesignationsController>()
            ? Get.find<DesignationsController>()
            : Get.put(DesignationsController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const DesignationsHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildDesignationsContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildDesignationsContent(
    ThemeController themeController,
    DesignationsController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // + Add Designation Primary Button
          CommonButton(
            text: AppString.addDesignationBtn,
            onPressed: controller.onAddDesignation,
          ),

          const SizedBox(height: 16),

          // Search Bar with Download Icon
          SearchWithDownloadBar(
            hintText: AppString.searchDesignationsHint,
            searchController: controller.searchController,
            onFilterTap: controller.onFilterTap,
            onDownloadTap: controller.onDownloadTap,
          ),

          const SizedBox(height: 20),

          // Designation Cards List
          Obx(() {
            final items = controller.filteredDesignations;
            return Column(
              children: items.map<Widget>((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: DesignationCard(
                    item: item,
                    onTap: () => controller.onDesignationTap(item),
                  ),
                );
              }).toList(),
            );
          }),

          const SizedBox(height: 6),

          // Pagination Card at Bottom
          const DesignationsPaginationCard(),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
