// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/workload/workload_controller.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/workload_billable_card.dart';
import 'widgets/workload_filter_card.dart';
import 'widgets/workload_header.dart';
import 'widgets/workload_legend_card.dart';
import 'widgets/workload_metrics_card.dart';
import 'widgets/workload_weekly_table_card.dart';

class WorkloadScreen extends StatelessWidget {
  const WorkloadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.isRegistered<WorkloadController>()
        ? Get.find<WorkloadController>()
        : Get.put(WorkloadController());

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const WorkloadHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Content Section
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  // Filter Controls Card
                  WorkloadFilterCard(),

                  SizedBox(height: 16),

                  // 4 Metric Summary Cards Grid
                  WorkloadMetricsCard(),

                  SizedBox(height: 16),

                  // Billable Utilization Card
                  WorkloadBillableCard(),

                  SizedBox(height: 16),

                  // Workload Legend Card
                  WorkloadLegendCard(),

                  SizedBox(height: 16),

                  // Weekly Workload Members Table Card
                  WorkloadWeeklyTableCard(),

                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
