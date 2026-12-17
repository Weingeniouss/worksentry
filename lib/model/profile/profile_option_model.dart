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
        fallbackIcon: AppIcon.personOutline,
      ),
      ProfileOptionModel(
        id: '2',
        title: AppString.projects,
        subtitle: AppString.projectsSub,
        fallbackIcon: AppIcon.assignment,
      ),
      ProfileOptionModel(
        id: '3',
        title: AppString.invoices,
        subtitle: AppString.invoicesSub,
        fallbackIcon: AppIcon.barChart,
      ),
    ];
  }

  static List<ProfileOptionModel> getAdministrationOptions() {
    return [
      ProfileOptionModel(
        id: '4',
        title: AppString.designations,
        subtitle: AppString.designationsSub,
        fallbackIcon: AppIcon.personOutline,
      ),
      ProfileOptionModel(
        id: '5',
        title: AppString.departments,
        subtitle: AppString.departmentsSub,
        fallbackIcon: AppIcon.personOutline,
      ),
      ProfileOptionModel(
        id: '6',
        title: AppString.holidays,
        subtitle: AppString.holidaysSub,
        fallbackIcon: AppIcon.calendarToday,
      ),
      ProfileOptionModel(
        id: '7',
        title: AppString.breaks,
        subtitle: AppString.breaksSub,
        fallbackIcon: AppIcon.accessTime,
      ),
      ProfileOptionModel(
        id: '8',
        title: AppString.supportAndTickets,
        subtitle: AppString.supportAndTicketsSub,
        fallbackIcon: AppIcon.barChart,
      ),
    ];
  }
}
