// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home_controller.dart';
import 'package:worksentry/view/utils/widgets/common_padding.dart';

import 'widgets/home_header.dart';
import 'widgets/quick_actions.dart';
import 'widgets/stats_cards_row.dart';
import 'widgets/team_time_card.dart';
import 'widgets/todays_activity_list.dart';
import 'widgets/trial_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<HomeController>()) {
      Get.put(HomeController());
    }

    return CommonPadding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top App Bar Header & Greeting
            const HomeHeader(),

            SizedBox(height: Get.height * 0.022),

            homeScreenData(),
          ],
        ),
      ),
    );
  }
}

Widget homeScreenData() {
  return Column(
    children: [
      // Team Time Today Blue Card (22h 13m)
      const TeamTimeCard(),

      SizedBox(height: Get.height * 0.018),

      // Active Members & Productive Today Row
      const StatsCardsRow(),

      SizedBox(height: Get.height * 0.025),

      // Quick Actions Section
      const QuickActionsSection(),

      SizedBox(height: Get.height * 0.025),

      // Today's Activity Section
      const TodaysActivityList(),

      SizedBox(height: Get.height * 0.022),

      // Free Trial Expiry Banner Card
      const TrialBannerCard(),

      SizedBox(height: Get.height * 0.018),
    ],
  );
}
