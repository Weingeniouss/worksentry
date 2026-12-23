// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class TaskStatusModel {
  final String title;
  final Color color;
  final Color bgLightColor;
  final String meaning;
  final String whenToUse;

  TaskStatusModel({
    required this.title,
    required this.color,
    required this.bgLightColor,
    required this.meaning,
    required this.whenToUse,
  });

  TaskStatusModel copyWith({
    String? title,
    Color? color,
    Color? bgLightColor,
    String? meaning,
    String? whenToUse,
  }) {
    return TaskStatusModel(
      title: title ?? this.title,
      color: color ?? this.color,
      bgLightColor: bgLightColor ?? this.bgLightColor,
      meaning: meaning ?? this.meaning,
      whenToUse: whenToUse ?? this.whenToUse,
    );
  }

  static List<TaskStatusModel> getMockTaskStatuses() {
    return [
      TaskStatusModel(
        title: 'In Progress',
        color: const Color(0xFF2B3AEB),
        bgLightColor: const Color(0xFFEBF3FE),
        meaning: 'Work in progress',
        whenToUse: 'Developer/assignee working',
      ),
      TaskStatusModel(
        title: 'In Review',
        color: const Color(0xFF9333EA),
        bgLightColor: const Color(0xFFFBF0F9),
        meaning: 'Work completed, waiting for review',
        whenToUse: 'QA / Manager checking',
      ),
      TaskStatusModel(
        title: 'To be Tested',
        color: const Color(0xFFD97706),
        bgLightColor: const Color(0xFFFEF9C3),
        meaning: 'Ready for testing',
        whenToUse: 'QA testing pending',
      ),
      TaskStatusModel(
        title: 'Completed',
        color: const Color(0xFF16A34A),
        bgLightColor: const Color(0xFFDCFCE7),
        meaning: 'Work finished and approved',
        whenToUse: 'Final done state',
      ),
      TaskStatusModel(
        title: 'Input Needed',
        color: const Color(0xFFEA580C),
        bgLightColor: const Color(0xFFFFEDD5),
        meaning: 'Blocked, waiting for info',
        whenToUse: 'Client / teammate response',
      ),
      TaskStatusModel(
        title: 'Hold',
        color: const Color(0xFFDC2626),
        bgLightColor: const Color(0xFFFEE2E2),
        meaning: 'Temporarily paused',
        whenToUse: 'Dependency / priority change',
      ),
      TaskStatusModel(
        title: 'Reopen',
        color: const Color(0xFFF43F5E),
        bgLightColor: const Color(0xFFFFE4E6),
        meaning: 'Previously completed but reopened',
        whenToUse: 'Issue found again',
      ),
      TaskStatusModel(
        title: 'Canceled',
        color: const Color(0xFF475569),
        bgLightColor: const Color(0xFFF1F5F9),
        meaning: 'Task closed without completion',
        whenToUse: 'Not required anymore',
      ),
    ];
  }
}
