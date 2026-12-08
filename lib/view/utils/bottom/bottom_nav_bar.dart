// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/model/bottom/nav_item_model.dart';
import 'package:worksentry/view/utils/app_color.dart';

class BottomNavBarPanel extends StatelessWidget {
  const BottomNavBarPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();
    final ThemeController themeController = Get.find<ThemeController>();
    final List<NavItemModel> items = NavItemModel.getNavItems();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final int currentIndex = controller.currentNavIndex.value;

      return Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          border: Border(
            top: BorderSide(
              color: AppColor.getInputBorderColor(isDark),
              width: 1.0,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.3)
                  : Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(items.length, (index) {
              final bool isSelected = currentIndex == index;
              final NavItemModel item = items[index];
              final Color iconColor = isSelected
                  ? AppColor.primaryButton
                  : AppColor.getInputHintColor(isDark);

              return Expanded(
                child: GestureDetector(
                  onTap: () => controller.changeNavIndex(index),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColor.getNavActiveBgColor(isDark)
                          : AppColor.transparent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (item.assetPath != null)
                          Image.asset(
                            item.assetPath!,
                            width: 22,
                            height: 22,
                            color: iconColor,
                            colorBlendMode: BlendMode.srcIn,
                            errorBuilder: (context, error, stackTrace) => Icon(
                              item.iconData ?? Icons.circle_outlined,
                              color: iconColor,
                              size: 22,
                            ),
                          )
                        else
                          Icon(
                            isSelected
                                ? (item.activeIconData ?? item.iconData)
                                : item.iconData,
                            color: iconColor,
                            size: 22,
                          ),
                        const SizedBox(height: 3),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            item.label,
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: isSelected
                                  ? AppColor.primaryButton
                                  : AppColor.getSubtitleTextColor(isDark),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      );
    });
  }
}
