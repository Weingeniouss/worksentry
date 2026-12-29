// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/roles_permissions/roles_permissions_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/profile/roles_permissions_model.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/widgets/common_switch.dart';

class PermissionGroupCard extends StatelessWidget {
  final PermissionGroupModel group;
  final int groupIndex;

  const PermissionGroupCard({
    super.key,
    required this.group,
    required this.groupIndex,
  });

  @override
  Widget build(BuildContext context) {
    final RolesPermissionsController controller =
        Get.find<RolesPermissionsController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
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
        child: Column(
          children: [
            // Card Header Row (Title, Count Ratio, Chevron Toggle)
            GestureDetector(
              onTap: () => controller.toggleGroupExpansion(groupIndex),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      group.title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          '${group.enabledCount} / ${group.totalCount}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColor.primaryButton,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(
                          group.isExpanded
                              ? Icons.keyboard_arrow_up_rounded
                              : Icons.keyboard_arrow_down_rounded,
                          size: 20,
                          color: AppColor.getSubtitleTextColor(isDark),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Card Body (Expanded Item Rows)
            if (group.isExpanded) ...[
              Divider(
                color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.4),
                height: 1,
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: group.items.asMap().entries.map<Widget>((entry) {
                    final int itemIndex = entry.key;
                    final PermissionItemModel item = entry.value;

                    return Column(
                      children: [
                        if (itemIndex > 0)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Divider(
                              color: AppColor.getInputBorderColor(isDark)
                                  .withValues(alpha: 0.3),
                              height: 1,
                            ),
                          ),
                        _buildItemRow(
                          item: item,
                          groupIndex: groupIndex,
                          itemIndex: itemIndex,
                          controller: controller,
                          isDark: isDark,
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ],
          ],
        ),
      );
    });
  }

  Widget _buildItemRow({
    required PermissionItemModel item,
    required int groupIndex,
    required int itemIndex,
    required RolesPermissionsController controller,
    required bool isDark,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                item.title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColor.getTitleTextColor(isDark),
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(width: 8),
            CommonSwitch(
              value: item.isEnabled,
              onChanged: (val) {
                controller.toggleItemPermission(groupIndex, itemIndex, val);
              },
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            // Scope Selector Pill Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColor.getInputFillColor(isDark),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColor.getInputBorderColor(isDark),
                  width: 1.0,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    item.scope,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_drop_down_rounded,
                    size: 16,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ],
              ),
            ),

            if (item.badgeText != null) ...[
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  item.badgeText!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: item.isBadgeBlue
                        ? AppColor.primaryButton
                        : const Color(0xFFD97706),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
