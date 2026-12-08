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
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top App Bar Header & Greeting
            const HomeHeader(),

            const SizedBox(height: 20),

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

      const SizedBox(height: 16),

      // Active Members & Productive Today Row
      const StatsCardsRow(),

      const SizedBox(height: 24),

      // Quick Actions Section
      const QuickActionsSection(),

      const SizedBox(height: 24),

      // Today's Activity Section
      const TodaysActivityList(),

      const SizedBox(height: 20),

      // Free Trial Expiry Banner Card
      const TrialBannerCard(),

      const SizedBox(height: 16),
    ],
  );
}
