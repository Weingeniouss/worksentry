// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/model/profile/task_status_model.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class TaskSettingsController extends GetxController {
  final RxList<TaskStatusModel> taskStatuses = <TaskStatusModel>[].obs;

  final List<Color> availableColors = [
    const Color(0xFF2B3AEB),
    const Color(0xFF9333EA),
    const Color(0xFFD97706),
    const Color(0xFF16A34A),
    const Color(0xFFEA580C),
    const Color(0xFFDC2626),
    const Color(0xFFF43F5E),
    const Color(0xFF475569),
    const Color(0xFF0EA5E9),
    const Color(0xFF14B8A6),
  ];

  @override
  void onInit() {
    super.onInit();
    taskStatuses.assignAll(TaskStatusModel.getMockTaskStatuses());
  }

  void updateStatusColor(int index, Color newColor) {
    final status = taskStatuses[index];
    final Color lightBg = newColor.withValues(alpha: 0.12);

    taskStatuses[index] = status.copyWith(
      color: newColor,
      bgLightColor: lightBg,
    );

    AppToast.showSuccess(
      title: 'Color Updated',
      description: '${status.title} color changed.',
    );
  }
}
