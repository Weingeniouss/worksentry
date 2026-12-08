// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class ReportItemModel {
  final String id;
  final String title;
  final String subtitle;
  final String? assetPath;
  final IconData? fallbackIcon;

  ReportItemModel({
    required this.id,
    required this.title,
    required this.subtitle,
    this.assetPath,
    this.fallbackIcon,
  });

  static List<ReportItemModel> getReportCategories() {
    return [
      ReportItemModel(
        id: '1',
        title: AppString.productivity,
        subtitle: AppString.productivitySub,
        assetPath: AppIcon.reports,
        fallbackIcon: Icons.bar_chart_rounded,
      ),
      ReportItemModel(
        id: '2',
        title: AppString.trackedHours,
        subtitle: AppString.trackedHoursSub,
        assetPath: AppIcon.clock,
        fallbackIcon: Icons.access_time_rounded,
      ),
      ReportItemModel(
        id: '3',
        title: AppString.activityLevel,
        subtitle: AppString.activityLevelSub,
        assetPath: AppIcon.tasks,
        fallbackIcon: Icons.assignment_turned_in_outlined,
      ),
      ReportItemModel(
        id: '4',
        title: AppString.appsAndWebsites,
        subtitle: AppString.appsAndWebsitesSub,
        assetPath: AppIcon.reports,
        fallbackIcon: Icons.bar_chart_rounded,
      ),
      ReportItemModel(
        id: '5',
        title: AppString.screenshots,
        subtitle: AppString.screenshotsSub,
        assetPath: AppIcon.reports,
        fallbackIcon: Icons.crop_original_rounded,
      ),
      ReportItemModel(
        id: '6',
        title: AppString.loginActivities,
        subtitle: AppString.loginActivitiesSub,
        assetPath: AppIcon.profile,
        fallbackIcon: Icons.person_outline_rounded,
      ),
    ];
  }
}
