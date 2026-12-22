// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class RoleHistoryCard extends StatelessWidget {
  const RoleHistoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.2)
                  : Colors.black.withValues(alpha: 0.02),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            // Table Header Columns Bar
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    _buildHeaderCell('Timestamp ↕', isDark),
                    const SizedBox(width: 16),
                    _buildHeaderCell('Affected user ↕', isDark),
                    const SizedBox(width: 16),
                    _buildHeaderCell('Role change', isDark),
                    const SizedBox(width: 16),
                    _buildHeaderCell('Performed by ↕', isDark),
                    const SizedBox(width: 16),
                    _buildHeaderCell('Verification ↕', isDark),
                  ],
                ),
              ),
            ),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.5),
              height: 1,
            ),

            const SizedBox(height: 48),

            // Empty State Icon & Label
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF1E293B)
                          : const Color(0xFFF1F5F9),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.move_to_inbox_rounded,
                      size: 26,
                      color: AppColor.getSubtitleTextColor(isDark),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppString.noRoleChangesYetTitle,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 48),
          ],
        ),
      );
    });
  }

  Widget _buildHeaderCell(String text, bool isDark) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColor.getSubtitleTextColor(isDark),
      ),
    );
  }
}
