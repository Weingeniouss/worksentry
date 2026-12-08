// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class ProfileOptionModel {
  final String id;
  final String title;
  final String subtitle;
  final String? assetPath;
  final IconData? fallbackIcon;

  ProfileOptionModel({
    required this.id,
    required this.title,
    required this.subtitle,
    this.assetPath,
    this.fallbackIcon,
  });

  static List<ProfileOptionModel> getWorkspaceOptions() {
    return [
      ProfileOptionModel(
        id: '1',
        title: AppString.peopleAndTeams,
        subtitle: AppString.peopleAndTeamsSub,
        assetPath: AppIcon.profile,
        fallbackIcon: Icons.person_outline_rounded,
      ),
      ProfileOptionModel(
        id: '2',
        title: AppString.projects,
        subtitle: AppString.projectsSub,
        assetPath: AppIcon.tasks,
        fallbackIcon: Icons.assignment_turned_in_outlined,
      ),
      ProfileOptionModel(
        id: '3',
        title: AppString.invoices,
        subtitle: AppString.invoicesSub,
        assetPath: AppIcon.reports,
        fallbackIcon: Icons.bar_chart_rounded,
      ),
    ];
  }

  static List<ProfileOptionModel> getAdministrationOptions() {
    return [
      ProfileOptionModel(
        id: '4',
        title: AppString.designations,
        subtitle: AppString.designationsSub,
        assetPath: AppIcon.profile,
        fallbackIcon: Icons.person_outline_rounded,
      ),
      ProfileOptionModel(
        id: '5',
        title: AppString.departments,
        subtitle: AppString.departmentsSub,
        assetPath: AppIcon.profile,
        fallbackIcon: Icons.person_outline_rounded,
      ),
      ProfileOptionModel(
        id: '6',
        title: AppString.holidays,
        subtitle: AppString.holidaysSub,
        assetPath: AppIcon.attendance,
        fallbackIcon: Icons.calendar_today_outlined,
      ),
      ProfileOptionModel(
        id: '7',
        title: AppString.breaks,
        subtitle: AppString.breaksSub,
        assetPath: AppIcon.clock,
        fallbackIcon: Icons.access_time_rounded,
      ),
      ProfileOptionModel(
        id: '8',
        title: AppString.supportAndTickets,
        subtitle: AppString.supportAndTicketsSub,
        assetPath: AppIcon.reports,
        fallbackIcon: Icons.bar_chart_rounded,
      ),
    ];
  }
}
