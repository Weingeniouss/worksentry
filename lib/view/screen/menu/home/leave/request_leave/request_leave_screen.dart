// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/menu/home/request_leave_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_icon.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

class RequestLeaveScreen extends StatelessWidget {
  const RequestLeaveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final RequestLeaveController controller =
        Get.isRegistered<RequestLeaveController>()
        ? Get.find<RequestLeaveController>()
        : Get.put(RequestLeaveController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar: < Leave & OT  Request leave
          _buildHeader(themeController),

          SizedBox(height: Get.height * 0.022),

          // Scrollable Form Card Body
          Expanded(
            child: _buildFormContent(themeController, controller, context),
          ),

          // Fixed Bottom Action Bar: Cancel | Request
          _buildBottomActionBar(themeController, controller),
        ],
      ),
    );
  }

  Widget _buildHeader(ThemeController themeController) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                AppString.leaveAndOtTitle,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColor.getSubtitleTextColor(isDark),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Padding(
            padding: const EdgeInsets.only(left: 34.0),
            child: Text(
              AppString.requestLeaveTitle,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColor.getTitleTextColor(isDark),
                letterSpacing: -0.3,
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildFormContent(
    ThemeController themeController,
    RequestLeaveController controller,
    BuildContext context,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Obx(() {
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
              // Member * Dropdown
              _buildLabelWithRedStar(AppString.memberReq, isDark),
              const SizedBox(height: 6),
              CommonDropdownField(
                label: '',
                valueText: controller.selectedMember.value,
                hintText: AppString.chooseMemberHint,
                items: controller.memberOptions,
                onItemSelected: controller.selectMember,
              ),

              const SizedBox(height: 16),

              // Leave type * Dropdown
              _buildLabelWithRedStar(AppString.leaveTypeReq, isDark),
              const SizedBox(height: 6),
              CommonDropdownField(
                label: '',
                valueText: controller.selectedLeaveType.value,
                hintText: AppString.chooseLeaveTypeHint,
                items: controller.leaveTypeOptions,
                onItemSelected: controller.selectLeaveType,
              ),

              const SizedBox(height: 18),

              // Duration Radio Pill Options Row
              Text(
                AppString.durationLabelText,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _buildDurationRadioPill(
                      title: AppString.fullDayOption,
                      index: 0,
                      controller: controller,
                      isDark: isDark,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildDurationRadioPill(
                      title: AppString.firstHalfOption,
                      index: 1,
                      controller: controller,
                      isDark: isDark,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildDurationRadioPill(
                      title: AppString.secondHalfOption,
                      index: 2,
                      controller: controller,
                      isDark: isDark,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // From * and To * Date Fields Row
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabelWithRedStar(AppString.fromReq, isDark),
                        const SizedBox(height: 6),
                        _buildDateField(
                          value: controller.fromDate.value,
                          onTap: () => controller.pickFromDate(context),
                          isDark: isDark,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabelWithRedStar(AppString.toReq, isDark),
                        const SizedBox(height: 6),
                        _buildDateField(
                          value: controller.toDate.value,
                          onTap: () => controller.pickToDate(context),
                          isDark: isDark,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),
              Text(
                controller.daysCountText.value,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                  color: AppColor.getSubtitleTextColor(isDark),
                ),
              ),

              const SizedBox(height: 18),

              // Note * Text Area
              _buildLabelWithRedStar(AppString.noteReq, isDark),
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: AppColor.getInputFillColor(isDark),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: AppColor.getInputBorderColor(isDark),
                    width: 1.0,
                  ),
                ),
                child: TextField(
                  controller: controller.noteController,
                  maxLines: 4,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                  decoration: InputDecoration(
                    hintText: AppString.notePlaceholderHint,
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: AppColor.getInputHintColor(isDark),
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildLabelWithRedStar(String text, bool isDark) {
    final parts = text.split('*');
    final label = parts[0].trim();

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColor.getTitleTextColor(isDark),
          ),
        ),
        if (parts.length > 1) ...[
          const SizedBox(width: 4),
          const Text(
            '*',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColor.errorRed,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDurationRadioPill({
    required String title,
    required int index,
    required RequestLeaveController controller,
    required bool isDark,
  }) {
    final bool isSelected = controller.durationOption.value == index;

    return GestureDetector(
      onTap: () => controller.selectDuration(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColor.getNavActiveBgColor(isDark)
              : AppColor.getInputFillColor(isDark),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColor.primaryButton
                : AppColor.getInputBorderColor(isDark),
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? AppIcon.radioButtonChecked : AppIcon.radioButtonOff,
              size: 18,
              color: isSelected
                  ? AppColor.primaryButton
                  : AppColor.getInputHintColor(isDark),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected
                      ? AppColor.primaryButton
                      : AppColor.getTitleTextColor(isDark),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateField({
    required String value,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: AppColor.getInputFillColor(isDark),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
        ),
        child: Row(
          children: [
            Icon(
              AppIcon.calendarMonth,
              size: 18,
              color: AppColor.getInputHintColor(isDark),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColor.getTitleTextColor(isDark),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomActionBar(
    ThemeController themeController,
    RequestLeaveController controller,
  ) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        padding: const EdgeInsets.only(top: 14, bottom: 6),
        color: AppColor.transparent,
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Get.back(),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: AppColor.getInputBorderColor(isDark)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: AppColor.getInputFillColor(isDark),
                ),
                child: Text(
                  AppString.cancel,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: ElevatedButton(
                onPressed: controller.submitRequest,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryButton,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  AppString.requestBtn,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColor.buttonText,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
