// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';

class NotificationModel {
  final String id;
  final String title;
  final String description;
  final String timeAgo;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final bool isUnread;

  NotificationModel({
    required this.id,
    required this.title,
    required this.description,
    required this.timeAgo,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    this.isUnread = true,
  });

  NotificationModel copyWith({bool? isUnread}) {
    return NotificationModel(
      id: id,
      title: title,
      description: description,
      timeAgo: timeAgo,
      icon: icon,
      iconBgColor: iconBgColor,
      iconColor: iconColor,
      isUnread: isUnread ?? this.isUnread,
    );
  }

  static List<NotificationModel> getMockNotifications() {
    return [
      NotificationModel(
        id: '1',
        title: 'Task Assigned: Redesign Dashboard',
        description:
            'Surbhi Soni assigned you a high-priority task in WorkSentry.',
        timeAgo: '10m ago',
        icon: AppIcon.assignment,
        iconBgColor: AppColor.navActiveBg,
        iconColor: AppColor.primaryButton,
        isUnread: true,
      ),
      NotificationModel(
        id: '2',
        title: 'Leave Request Approved',
        description:
            'Your leave request for Dec 24 – Dec 25 was approved by Admin.',
        timeAgo: '1h ago',
        icon: AppIcon.eventAvailable,
        iconBgColor: AppColor.approvedBadgeBg,
        iconColor: AppColor.successGreen,
        isUnread: true,
      ),
      NotificationModel(
        id: '3',
        title: 'Manual Time Request Pending',
        description:
            'Arpit Radadiya submitted 2h 30m manual time for client meeting.',
        timeAgo: '2h ago',
        icon: AppIcon.accessTime,
        iconBgColor: AppColor.pendingBadgeBg,
        iconColor: AppColor.amberText,
        isUnread: true,
      ),
      NotificationModel(
        id: '4',
        title: 'Weekly Report Ready',
        description:
            'The weekly team productivity report for Dec 14–20 is now available.',
        timeAgo: '1d ago',
        icon: AppIcon.barChart,
        iconBgColor: AppColor.navActiveBg,
        iconColor: AppColor.primaryButton,
        isUnread: false,
      ),
      NotificationModel(
        id: '5',
        title: 'Low Activity Alert',
        description: 'Desktop app recorded low member activity for 2 hours.',
        timeAgo: '2d ago',
        icon: AppIcon.warningAmber,
        iconBgColor: AppColor.rejectedBadgeBg,
        iconColor: AppColor.errorRed,
        isUnread: false,
      ),
    ];
  }
}
