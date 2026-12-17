// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class NavItemModel {
  final int index;
  final String label;
  final String? assetPath;
  final IconData? iconData;
  final IconData? activeIconData;

  NavItemModel({
    required this.index,
    required this.label,
    this.assetPath,
    this.iconData,
    this.activeIconData,
  });

  static List<NavItemModel> getNavItems() {
    return [
      NavItemModel(
        index: 0,
        label: AppString.navHome,
        iconData: AppIcon.homeOutlined,
        activeIconData: AppIcon.homeRounded,
      ),
      NavItemModel(
        index: 1,
        label: AppString.navAttendance,
        assetPath: AppIcon.attendance,
      ),
      NavItemModel(
        index: 2,
        label: AppString.navTasks,
        assetPath: AppIcon.tasks,
      ),
      NavItemModel(
        index: 3,
        label: AppString.navReports,
        assetPath: AppIcon.reports,
      ),
      NavItemModel(
        index: 4,
        label: AppString.navProfile,
        assetPath: AppIcon.profile,
      ),
    ];
  }
}
