// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';

class AppUsageItem {
  final String appName;
  final String timeText;

  AppUsageItem({required this.appName, required this.timeText});
}

class AppsBreakdownCard extends StatelessWidget {
  final String headerTitle;
  final List<AppUsageItem> appsList;
  final String? emptyText;
  final String? viewAllText;
  final VoidCallback? onViewAllTap;

  const AppsBreakdownCard({
    super.key,
    required this.headerTitle,
    required this.appsList,
    this.emptyText,
    this.viewAllText,
    this.onViewAllTap,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Title (e.g. Productive apps · 5 apps)
            Text(
              headerTitle,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColor.getTitleTextColor(isDark),
              ),
            ),

            const SizedBox(height: 14),

            if (appsList.isEmpty && emptyText != null)
              Text(
                emptyText!,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColor.getSubtitleTextColor(isDark),
                ),
              )
            else
              Column(
                children: appsList.map<Widget>((app) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            app.appName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: AppColor.getSubtitleTextColor(isDark),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          app.timeText,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColor.getTitleTextColor(isDark),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),

            if (viewAllText != null) ...[
              const SizedBox(height: 6),
              GestureDetector(
                onTap: onViewAllTap,
                child: Text(
                  viewAllText!,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColor.primaryButton,
                  ),
                ),
              ),
            ],
          ],
        ),
      );
    });
  }
}
