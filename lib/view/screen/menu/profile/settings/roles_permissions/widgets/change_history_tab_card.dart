// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/roles_permissions/roles_permissions_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class ChangeHistoryTabCard extends StatelessWidget {
  const ChangeHistoryTabCard({super.key});

  @override
  Widget build(BuildContext context) {
    final RolesPermissionsController controller =
        Get.find<RolesPermissionsController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      final historyList = controller.mockChangeHistoryList;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Filter & Action Controls Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColor.getCardColor(isDark),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColor.getInputBorderColor(isDark),
                width: 1.0,
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CommonDropdownField(
                        label: '',
                        valueText: controller.selectedChangeType.value,
                        hintText: 'All changes',
                        items: controller.changeTypeOptions,
                        onItemSelected: (val) =>
                            controller.selectedChangeType.value = val,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: CommonDropdownField(
                        label: '',
                        valueText: controller.selectedChangeRole.value,
                        hintText: AppString.anyRoleHint,
                        items: controller.changeRoleOptions,
                        onItemSelected: (val) =>
                            controller.selectedChangeRole.value = val,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: CommonDropdownField(
                        label: '',
                        valueText: controller.selectedChangePerson.value,
                        hintText: AppString.anyPersonHint,
                        items: controller.changePersonOptions,
                        onItemSelected: (val) =>
                            controller.selectedChangePerson.value = val,
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: controller.onRefreshHistory,
                      icon: Icon(
                        Icons.refresh_rounded,
                        size: 16,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                      label: Text(
                        AppString.refreshBtnText,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                        side: BorderSide(
                          color: AppColor.getInputBorderColor(isDark),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    OutlinedButton.icon(
                      onPressed: controller.onExportCsv,
                      icon: Icon(
                        Icons.file_download_outlined,
                        size: 16,
                        color: AppColor.getTitleTextColor(isDark),
                      ),
                      label: Text(
                        AppString.exportCsvBtn,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                        side: BorderSide(
                          color: AppColor.getInputBorderColor(isDark),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Change History Data Table Card
          Container(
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
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Table Header Row
                    Row(
                      children: [
                        _buildCell('When ↕', isDark, isHeader: true, width: 140),
                        _buildCell('Changed by ↕', isDark, isHeader: true, width: 120),
                        _buildCell('Target ↕', isDark, isHeader: true, width: 130),
                        _buildCell('What', isDark, isHeader: true, width: 220),
                        _buildCell('Before', isDark, isHeader: true, width: 110),
                        _buildCell('After', isDark, isHeader: true, width: 120),
                        _buildCell('Action ↕', isDark, isHeader: true, width: 130),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Divider(
                      color: AppColor.getInputBorderColor(isDark)
                          .withValues(alpha: 0.5),
                      height: 1,
                    ),
                    const SizedBox(height: 8),

                    // Data Rows
                    Column(
                      children: historyList.map<Widget>((item) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            children: [
                              _buildCell(item['when']!, isDark, width: 140),
                              _buildCell(item['changedBy']!, isDark,
                                  width: 120, isBold: true),
                              _buildCell(item['target']!, isDark, width: 130),
                              _buildCell(item['what']!, isDark, width: 220),
                              _buildCell(item['before']!, isDark,
                                  width: 110, isMuted: true),
                              _buildCell(item['after']!, isDark,
                                  width: 120, isBold: true),
                              _buildCell(item['action']!, isDark,
                                  width: 130, isMuted: true),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildCell(
    String text,
    bool isDark, {
    required double width,
    bool isHeader = false,
    bool isBold = false,
    bool isMuted = false,
  }) {
    return SizedBox(
      width: width,
      child: Text(
        text,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: isHeader ? 12.5 : 12,
          fontWeight: isHeader
              ? FontWeight.w700
              : (isBold ? FontWeight.w700 : FontWeight.w400),
          color: isHeader
              ? AppColor.getSubtitleTextColor(isDark)
              : (isMuted
                  ? AppColor.getInputHintColor(isDark)
                  : AppColor.getTitleTextColor(isDark)),
        ),
      ),
    );
  }
}
