// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class NavItemModel {
  final String? assetPath;
  final IconData? iconData;
  final IconData? activeIconData;
  final String label;

  NavItemModel({
    this.assetPath,
    this.iconData,
    this.activeIconData,
    required this.label,
  });

  static List<NavItemModel> getNavItems() {
    return [
      NavItemModel(
        assetPath: null,
        iconData: Icons.home_outlined,
        activeIconData: Icons.home_rounded,
        label: AppString.navHome,
      ),
      NavItemModel(
        assetPath: AppIcon.attendance,
        label: AppString.navAttendance,
      ),
      NavItemModel(
        assetPath: AppIcon.tasks,
        label: AppString.navTasks,
      ),
      NavItemModel(
        assetPath: AppIcon.reports,
        label: AppString.navReports,
      ),
      NavItemModel(
        assetPath: AppIcon.profile,
        label: AppString.navProfile,
      ),
    ];
  }
}
