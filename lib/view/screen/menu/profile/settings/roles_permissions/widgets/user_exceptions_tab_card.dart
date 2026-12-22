// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/roles_permissions/roles_permissions_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';

class UserExceptionsTabCard extends StatelessWidget {
  const UserExceptionsTabCard({super.key});

  @override
  Widget build(BuildContext context) {
    final RolesPermissionsController controller =
        Get.find<RolesPermissionsController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final people = controller.filteredPeopleList;
      final selectedPerson = controller.selectedPerson.value;
      final bool isMobile = Get.width < 600;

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: User exceptions & subtitle
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppString.userExceptionsTab,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AppString.userExceptionsSub,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColor.getSubtitleTextColor(isDark),
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),

            Divider(
              color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.5),
              height: 1,
            ),

            if (isMobile) ...[
              // Mobile View: Top Search Field + Horizontal Scrollable Member List
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    // Search People Field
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
                        controller: controller.peopleSearchController,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                        decoration: InputDecoration(
                          hintText: AppString.searchPeopleHint,
                          hintStyle: TextStyle(
                            fontSize: 12,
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

                    const SizedBox(height: 12),

                    // Horizontal Member Avatar Chips
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: Row(
                        children: people.map((person) {
                          final bool isSelected = selectedPerson != null &&
                              selectedPerson['name'] == person['name'];

                          return Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: GestureDetector(
                              onTap: () => controller.selectPerson(person),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColor.primaryButton
                                      : AppColor.getInputFillColor(isDark),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColor.primaryButton
                                        : AppColor.getInputBorderColor(isDark),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? Colors.white.withValues(alpha: 0.2)
                                            : AppColor.getNavActiveBgColor(isDark),
                                        shape: BoxShape.circle,
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        person['initials']!,
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          color: isSelected
                                              ? AppColor.white
                                              : AppColor.primaryButton,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      person['name']!,
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: isSelected
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: isSelected
                                            ? AppColor.white
                                            : AppColor.getTitleTextColor(isDark),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),

              Divider(
                color: AppColor.getInputBorderColor(isDark).withValues(alpha: 0.5),
                height: 1,
              ),

              // Mobile Exception Details / Empty State Content
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
                child: selectedPerson == null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 52,
                              height: 52,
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
                              AppString.chooseAPersonTitle,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: AppColor.getTitleTextColor(isDark),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              AppString.chooseAPersonSub,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w400,
                                color: AppColor.getSubtitleTextColor(isDark),
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${AppString.exceptionsForPrefix}${selectedPerson['name']}',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: AppColor.getTitleTextColor(isDark),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Role: ${selectedPerson['role']}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppColor.primaryButton,
                                    ),
                                  ),
                                ],
                              ),
                              IconButton(
                                onPressed: () => controller.selectPerson(null),
                                icon: Icon(
                                  Icons.close_rounded,
                                  color: AppColor.getSubtitleTextColor(isDark),
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 24.0),
                              child: Text(
                                'No custom exceptions configured for this user.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColor.getSubtitleTextColor(isDark),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ] else ...[
              // Tablet / Desktop Split View (2 Columns)
              SizedBox(
                height: 380,
                child: Row(
                  children: [
                    SizedBox(
                      width: 170,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColor.getInputFillColor(isDark),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: AppColor.getInputBorderColor(isDark),
                                  width: 1.0,
                                ),
                              ),
                              child: TextField(
                                controller: controller.peopleSearchController,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColor.getTitleTextColor(isDark),
                                ),
                                decoration: InputDecoration(
                                  hintText: AppString.searchPeopleHint,
                                  hintStyle: TextStyle(
                                    fontSize: 12,
                                    color: AppColor.getInputHintColor(isDark),
                                  ),
                                  prefixIcon: Icon(
                                    AppIcon.search,
                                    color: AppColor.getInputHintColor(isDark),
                                    size: 16,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 8,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              itemCount: people.length,
                              itemBuilder: (context, index) {
                                final person = people[index];
                                final bool isSelected = selectedPerson != null &&
                                    selectedPerson['name'] == person['name'];

                                return GestureDetector(
                                  onTap: () => controller.selectPerson(person),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? AppColor.getNavActiveBgColor(isDark)
                                          : Colors.transparent,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 32,
                                          height: 32,
                                          decoration: BoxDecoration(
                                            color: AppColor.getNavActiveBgColor(isDark),
                                            shape: BoxShape.circle,
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            person['initials']!,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w800,
                                              color: AppColor.primaryButton,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                person['name']!,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColor.getTitleTextColor(
                                                    isDark,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                person['role']!,
                                                style: TextStyle(
                                                  fontSize: 10.5,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColor.getInputHintColor(
                                                    isDark,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    VerticalDivider(
                      color: AppColor.getInputBorderColor(isDark)
                          .withValues(alpha: 0.5),
                      width: 1,
                    ),

                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: selectedPerson == null
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 52,
                                      height: 52,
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
                                      AppString.chooseAPersonTitle,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: AppColor.getTitleTextColor(isDark),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      AppString.chooseAPersonSub,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w400,
                                        color: AppColor.getSubtitleTextColor(isDark),
                                        height: 1.35,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${AppString.exceptionsForPrefix}${selectedPerson['name']}',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: AppColor.getTitleTextColor(isDark),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Role: ${selectedPerson['role']}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: AppColor.primaryButton,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Expanded(
                                    child: Center(
                                      child: Text(
                                        'No custom exceptions configured for this user.',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: AppColor.getSubtitleTextColor(isDark),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      );
    });
  }
}
