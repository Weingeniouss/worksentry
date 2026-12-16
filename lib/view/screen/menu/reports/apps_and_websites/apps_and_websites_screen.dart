// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/apps_and_websites_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/home/leave/widgets/search_with_download_bar.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/app_usage_card.dart';
import 'widgets/apps_and_websites_header.dart';
import 'widgets/apps_pagination_card.dart';

class AppsAndWebsitesScreen extends StatelessWidget {
  const AppsAndWebsitesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppsAndWebsitesController controller =
        Get.isRegistered<AppsAndWebsitesController>()
            ? Get.find<AppsAndWebsitesController>()
            : Get.put(AppsAndWebsitesController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const AppsAndWebsitesHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildAppsContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildAppsContent(
    ThemeController themeController,
    AppsAndWebsitesController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar with Download Icon
          SearchWithDownloadBar(
            hintText: AppString.searchAppsProjectsMembersHint,
            searchController: controller.searchController,
            onFilterTap: controller.onFilterTap,
            onDownloadTap: controller.onDownloadTap,
          ),

          const SizedBox(height: 20),

          // App Usage Cards List
          Obx(() {
            final items = controller.filteredAppsList;
            return Column(
              children: items.map<Widget>((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: AppUsageCard(item: item),
                );
              }).toList(),
            );
          }),

          const SizedBox(height: 6),

          // Pagination Card at Bottom
          const AppsPaginationCard(),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
