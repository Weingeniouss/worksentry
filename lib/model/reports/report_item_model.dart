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
        fallbackIcon: AppIcon.barChart,
      ),
      ReportItemModel(
        id: '2',
        title: AppString.trackedHours,
        subtitle: AppString.trackedHoursSub,
        fallbackIcon: AppIcon.accessTime,
      ),
      ReportItemModel(
        id: '3',
        title: AppString.activityLevel,
        subtitle: AppString.activityLevelSub,
        fallbackIcon: AppIcon.assignment,
      ),
      ReportItemModel(
        id: '4',
        title: AppString.appsAndWebsites,
        subtitle: AppString.appsAndWebsitesSub,
        fallbackIcon: AppIcon.barChart,
      ),
      ReportItemModel(
        id: '5',
        title: AppString.screenshots,
        subtitle: AppString.screenshotsSub,
        fallbackIcon: AppIcon.cropOriginal,
      ),
      ReportItemModel(
        id: '6',
        title: AppString.loginActivities,
        subtitle: AppString.loginActivitiesSub,
        fallbackIcon: AppIcon.personOutline,
      ),
    ];
  }
}
