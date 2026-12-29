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

          SizedBox(height: Get.height * 0.022),

          // Main Scrollable Content Section
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filter Controls Card
                  const WorkloadFilterCard(),

                  SizedBox(height: Get.height * 0.018),

                  // 4 Metric Summary Cards Grid
                  const WorkloadMetricsCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Billable Utilization Card
                  const WorkloadBillableCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Workload Legend Card
                  const WorkloadLegendCard(),

                  SizedBox(height: Get.height * 0.018),

                  // Weekly Workload Members Table Card
                  const WorkloadWeeklyTableCard(),

                  SizedBox(height: Get.height * 0.022),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
