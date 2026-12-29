// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/notifications_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/menu/notification_model.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NotificationsController controller =
        Get.isRegistered<NotificationsController>()
            ? Get.find<NotificationsController>()
            : Get.put(NotificationsController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar
          _buildHeader(themeController, controller),

          SizedBox(height: Get.height * 0.022),

          // Main Scrollable Body
          Expanded(child: _buildNotificationsBody(themeController, controller)),
        ],
      ),
    );
  }

  Widget _buildHeader(
    ThemeController themeController,
    NotificationsController controller,
  ) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: Icon(
                  AppIcon.chevronLeft,
                  color: AppColor.getTitleTextColor(isDark),
                  size: 28,
                ),
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.only(right: 6),
              ),
              Text(
                AppString.notificationsTitle,
                style: TextStyle(
                  fontSize: Get.width * 0.055,
                  fontWeight: FontWeight.w800,
                  color: AppColor.getTitleTextColor(isDark),
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
          Row(
            children: [
              GestureDetector(
                onTap: controller.markAllAsRead,
                child: const Text(
                  AppString.markAllRead,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColor.primaryButton,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: controller.clearAll,
                child: Text(
                  AppString.clearAll,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildNotificationsBody(
    ThemeController themeController,
    NotificationsController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Subtitle Text
        Obx(() {
          final bool isDark = themeController.isDarkMode.value;
          return Text(
            AppString.notificationsScreenSub,
            style: TextStyle(
              fontSize: Get.width * 0.033,
              fontWeight: FontWeight.w400,
              color: AppColor.getSubtitleTextColor(isDark),
            ),
          );
        }),

        SizedBox(height: Get.height * 0.018),

        // Segment Filter Toggle Bar (All, Unread)
        _buildFilterSegmentToggle(themeController, controller),

        SizedBox(height: Get.height * 0.02),

        // Notifications List or Empty View
        Expanded(
          child: Obx(() {
            final items = controller.filteredNotifications;

            if (items.isEmpty) {
              return _buildEmptyView(themeController);
            }

            return ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final NotificationModel item = items[index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: _buildNotificationCard(
                    item: item,
                    themeController: themeController,
                    controller: controller,
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }

  Widget _buildFilterSegmentToggle(
    ThemeController themeController,
    NotificationsController controller,
  ) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int selectedIndex = controller.selectedFilterIndex.value;
      final int totalCount = controller.notificationsList.length;
      final int unreadCount = controller.unreadCount;

      return Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: AppColor.getSegmentTrackColor(isDark),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTabSegment(
              title: AppString.allTab,
              countStr: '$totalCount',
              isSelected: selectedIndex == 0,
              onTap: () => controller.selectFilter(0),
              isDark: isDark,
            ),
            _buildTabSegment(
              title: AppString.unreadTab,
              countStr: '$unreadCount',
              isSelected: selectedIndex == 1,
              onTap: () => controller.selectFilter(1),
              isDark: isDark,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildTabSegment({
    required String title,
    required String countStr,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark
                  ? AppColor.primaryButton
                  : AppColor.getNavActiveBgColor(isDark))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected
                    ? (isDark ? AppColor.white : AppColor.primaryButton)
                    : AppColor.getSubtitleTextColor(isDark),
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected
                    ? (isDark
                        ? Colors.white.withValues(alpha: 0.2)
                        : AppColor.primaryButton.withValues(alpha: 0.15))
                    : AppColor.getInputBorderColor(isDark)
                        .withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                countStr,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: isSelected
                      ? (isDark ? AppColor.white : AppColor.primaryButton)
                      : AppColor.getSubtitleTextColor(isDark),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationCard({
    required NotificationModel item,
    required ThemeController themeController,
    required NotificationsController controller,
  }) {
    final bool isDark = themeController.isDarkMode.value;

    return GestureDetector(
      onTap: () => controller.markAsRead(item.id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: item.isUnread
              ? (isDark
                  ? const Color(0xFF1E293B)
                  : const Color(0xFFF8FAFC))
              : AppColor.getCardColor(isDark),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: item.isUnread
                ? AppColor.primaryButton.withValues(alpha: 0.4)
                : AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.2)
                  : Colors.black.withValues(alpha: 0.02),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon Badge
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isDark
                    ? item.iconColor.withValues(alpha: 0.2)
                    : item.iconBgColor,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(
                item.icon,
                color: item.iconColor,
                size: 20,
              ),
            ),

            const SizedBox(width: 12),

            // Content Column
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColor.getTitleTextColor(isDark),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item.timeAgo,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w400,
                          color: AppColor.getInputHintColor(isDark),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Text(
                    item.description,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w400,
                      color: AppColor.getSubtitleTextColor(isDark),
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),

            if (item.isUnread) ...[
              const SizedBox(width: 8),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColor.primaryButton,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyView(ThemeController themeController) {
    final bool isDark = themeController.isDarkMode.value;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColor.getNavActiveBgColor(isDark),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              AppIcon.notifications,
              size: 34,
              color: AppColor.primaryButton,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            AppString.noNotificationsTitle,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: AppColor.getTitleTextColor(isDark),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            AppString.noNotificationsSub,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: AppColor.getSubtitleTextColor(isDark),
            ),
          ),
        ],
      ),
    );
  }
}
