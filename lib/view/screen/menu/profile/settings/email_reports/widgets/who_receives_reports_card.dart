// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/email_reports/email_reports_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_switch.dart';

class WhoReceivesReportsCard extends StatelessWidget {
  const WhoReceivesReportsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final EmailReportsController controller = Get.find<EmailReportsController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Column(
        children: [
          // Who is in the reports Card
          Container(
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
                Text(
                  AppString.whoIsInReportsTitle,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  AppString.whoIsInReportsSub,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 16),

                Divider(
                  color: AppColor.getInputBorderColor(isDark)
                      .withValues(alpha: 0.4),
                  height: 1,
                ),
                const SizedBox(height: 14),

                Text(
                  AppString.teamsHeaderLabel,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  AppString.noTeamsChosenSub,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ),

                const SizedBox(height: 14),
                Divider(
                  color: AppColor.getInputBorderColor(isDark)
                      .withValues(alpha: 0.4),
                  height: 1,
                ),
                const SizedBox(height: 14),

                Text(
                  AppString.peopleNotInReportsHeader,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  AppString.peopleNotInReportsSub,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColor.getSubtitleTextColor(isDark),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Who gets the reports Card
          Container(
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
                Text(
                  AppString.whoGetsReportsTitle,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 14),

                Divider(
                  color: AppColor.getInputBorderColor(isDark)
                      .withValues(alpha: 0.4),
                  height: 1,
                ),
                const SizedBox(height: 14),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppString.sendToAllAdminsLabel,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColor.getTitleTextColor(isDark),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            AppString.sendToAllAdminsSub,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColor.getSubtitleTextColor(isDark),
                            ),
                          ),
                        ],
                      ),
                    ),
                    CommonSwitch(
                      value: controller.sendToAllAdmins.value,
                      onChanged: (val) => controller.sendToAllAdmins.value = val,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // My Email Card
          Container(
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
                Text(
                  AppString.myEmailHeader,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  AppString.myEmailSub,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 14),

                Divider(
                  color: AppColor.getInputBorderColor(isDark)
                      .withValues(alpha: 0.4),
                  height: 1,
                ),
                const SizedBox(height: 12),

                _buildMyEmailSwitchRow(
                  title: AppString.iReceiveDailyReport,
                  value: controller.receiveDailyReport.value,
                  onChanged: (val) => controller.receiveDailyReport.value = val,
                  isDark: isDark,
                ),
                _buildMyEmailSwitchRow(
                  title: AppString.iReceiveWeeklyReport,
                  value: controller.receiveWeeklyReport.value,
                  onChanged: (val) => controller.receiveWeeklyReport.value = val,
                  isDark: isDark,
                ),
                _buildMyEmailSwitchRow(
                  title: AppString.iReceiveMonthlyReport,
                  value: controller.receiveMonthlyReport.value,
                  onChanged: (val) => controller.receiveMonthlyReport.value = val,
                  isDark: isDark,
                ),
                _buildMyEmailSwitchRow(
                  title: AppString.iReceiveTaskSummary,
                  value: controller.receiveTaskSummary.value,
                  onChanged: (val) => controller.receiveTaskSummary.value = val,
                  isDark: isDark,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Other People Card
          Container(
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
                Text(
                  AppString.otherPeopleHeader,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  AppString.otherPeopleSub,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    color: AppColor.getSubtitleTextColor(isDark),
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 14),

                Divider(
                  color: AppColor.getInputBorderColor(isDark)
                      .withValues(alpha: 0.4),
                  height: 1,
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Checkbox(
                        value: controller.samePeopleForAllReports.value,
                        activeColor: AppColor.primaryButton,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        onChanged: (val) => controller
                            .samePeopleForAllReports.value = val ?? false,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        AppString.samePeopleForAllReportsCheckbox,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                Center(
                  child: Text(
                    AppString.noOtherPeopleYetText,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColor.getInputHintColor(isDark),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _buildMyEmailSwitchRow({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: AppColor.getTitleTextColor(isDark),
            ),
          ),
          CommonSwitch(
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
