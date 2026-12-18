// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/reports/login_activities_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';

class MemberMultiSelectSheet extends StatelessWidget {
  const MemberMultiSelectSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginActivitiesController controller =
        Get.find<LoginActivitiesController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final memberOptions = controller.filteredMemberOptions;

      return Container(
        constraints: BoxConstraints(
          maxHeight: Get.height * 0.55,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColor.getInputHintColor(isDark).withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Search Members Field Bar
            Container(
              decoration: BoxDecoration(
                color: AppColor.getInputFillColor(isDark),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColor.getInputBorderColor(isDark),
                  width: 1.0,
                ),
              ),
              child: TextField(
                controller: controller.memberSearchController,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColor.getTitleTextColor(isDark),
                ),
                decoration: InputDecoration(
                  hintText: 'Search members',
                  hintStyle: TextStyle(
                    fontSize: 14,
                    color: AppColor.getInputHintColor(isDark),
                  ),
                  prefixIcon: Icon(
                    AppIcon.search,
                    color: AppColor.getInputHintColor(isDark),
                    size: 18,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Select all Link
            Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: controller.selectAllMembers,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 4.0),
                  child: Text(
                    'Select all',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColor.linkBlue,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Member Checkbox List
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: memberOptions.map((member) {
                    final bool isSelected =
                        controller.selectedMembersSet.contains(member);

                    return GestureDetector(
                      onTap: () => controller.toggleMemberSelection(member),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 4),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColor.getNavActiveBgColor(isDark)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 24,
                              height: 24,
                              child: Checkbox(
                                value: isSelected,
                                activeColor: AppColor.primaryButton,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                onChanged: (val) {
                                  controller.toggleMemberSelection(member);
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              member,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: isSelected
                                    ? AppColor.primaryButton
                                    : AppColor.getTitleTextColor(isDark),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
