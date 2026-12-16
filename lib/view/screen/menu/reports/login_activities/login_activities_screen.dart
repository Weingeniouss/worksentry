// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/login_activities_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/home/leave/widgets/search_with_download_bar.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/login_activities_header.dart';
import 'widgets/login_activity_card.dart';
import 'widgets/login_pagination_card.dart';

class LoginActivitiesScreen extends StatelessWidget {
  const LoginActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginActivitiesController controller =
        Get.isRegistered<LoginActivitiesController>()
            ? Get.find<LoginActivitiesController>()
            : Get.put(LoginActivitiesController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const LoginActivitiesHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Body
          Expanded(child: _buildLoginContent(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildLoginContent(
    ThemeController themeController,
    LoginActivitiesController controller,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar with Download Icon
          SearchWithDownloadBar(
            hintText: AppString.searchMemberIpPlaceHint,
            searchController: controller.searchController,
            onFilterTap: controller.onFilterTap,
            onDownloadTap: controller.onDownloadTap,
          ),

          const SizedBox(height: 20),

          // Login Activity Cards List
          Obx(() {
            final items = controller.filteredActivities;
            return Column(
              children: items.map<Widget>((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: LoginActivityCard(item: item),
                );
              }).toList(),
            );
          }),

          const SizedBox(height: 6),

          // Pagination Card at Bottom
          const LoginPaginationCard(),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
