// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/profile/profile_option_model.dart';
import 'package:worksentry/view/utils/app_color.dart';

class ProfileOptionCard extends StatelessWidget {
  final ProfileOptionModel option;
  final VoidCallback onTap;

  const ProfileOptionCard({
    super.key,
    required this.option,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final Color iconColor = AppColor.getSubtitleTextColor(isDark);

      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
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
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              // Icon on Left
              if (option.assetPath != null)
                Image.asset(
                  option.assetPath!,
                  width: 24,
                  height: 24,
                  color: iconColor,
                  colorBlendMode: BlendMode.srcIn,
                  errorBuilder: (context, error, stackTrace) => Icon(
                    option.fallbackIcon ?? Icons.circle_outlined,
                    size: 24,
                    color: iconColor,
                  ),
                )
              else
                Icon(
                  option.fallbackIcon ?? Icons.circle_outlined,
                  size: 24,
                  color: iconColor,
                ),

              const SizedBox(width: 14),

              // Title & Subtitle Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      option.title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      option.subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColor.getSubtitleTextColor(isDark),
                      ),
                    ),
                  ],
                ),
              ),

              // Right Chevron Icon
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: AppColor.getInputHintColor(isDark),
              ),
            ],
          ),
        ),
      );
    });
  }
}
