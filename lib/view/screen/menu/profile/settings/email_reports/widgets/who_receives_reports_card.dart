// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/email_reports/email_reports_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/reports/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';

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
          // Card 1: Who is in the reports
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
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Who is in the reports',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'The same for the daily, weekly and monthly report.',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 16),

                Text(
                  'Teams',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'No team chosen: everyone in the company. No teams yet.',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  'People not in the reports',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Leave out people who do not need to be reported on, such as owners or managers who do not track time. Admins among them still receive reports.',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 8),
                CommonDropdownField(
                  label: '',
                  valueText: controller.peopleNotInReports.value,
                  hintText: 'Select option',
                  items: controller.peopleNotInReportsOptions,
                  onItemSelected: (val) => controller.peopleNotInReports.value = val,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Card 2: Who gets the reports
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
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Who gets the reports',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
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
                            'Send to all Admins',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColor.getTitleTextColor(isDark),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Each Admin can switch reports off under My email or from the email.',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColor.getSubtitleTextColor(isDark),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: controller.sendToAllAdmins.value,
                      activeColor: AppColor.primaryButton,
                      onChanged: (val) => controller.sendToAllAdmins.value = val,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Card 3: My email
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
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'My email',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Only for you. Applies when Admins get the reports.',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AppColor.getSubtitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 14),

                _buildSwitchRow('I receive the daily report', controller.receiveDailyReport.value, (val) => controller.receiveDailyReport.value = val, isDark),
                _buildSwitchRow('I receive the weekly report', controller.receiveWeeklyReport.value, (val) => controller.receiveWeeklyReport.value = val, isDark),
                _buildSwitchRow('I receive the monthly report', controller.receiveMonthlyReport.value, (val) => controller.receiveMonthlyReport.value = val, isDark),
                _buildSwitchRow('I receive the task summary', controller.receiveTaskSummary.value, (val) => controller.receiveTaskSummary.value = val, isDark),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Card 4: Other people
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
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Other people',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.getTitleTextColor(isDark),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Anyone else, such as HR or an accountant. Up to 10 people. They must confirm by email before reports are sent.',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    color: AppColor.getSubtitleTextColor(isDark),
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 14),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: AppColor.getInputFillColor(isDark),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColor.getInputBorderColor(isDark),
                            width: 1.0,
                          ),
                        ),
                        child: TextField(
                          controller: controller.otherEmailController,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColor.getTitleTextColor(isDark),
                          ),
                          decoration: InputDecoration(
                            hintText: 'name@company.com',
                            hintStyle: TextStyle(
                              fontSize: 13,
                              color: AppColor.getInputHintColor(isDark),
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(vertical: 10),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: controller.onAddOtherPerson,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark
                            ? const Color(0xFF334155)
                            : const Color(0xFFE2E8F0),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                      child: Text(
                        'Add',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                    ),
                  ],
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
                        onChanged: (val) => controller.samePeopleForAllReports.value = val ?? false,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Same people for all reports',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Empty State: No other people yet
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF1E293B)
                              : const Color(0xFFF1F5F9),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.mail_outline_rounded,
                          size: 22,
                          color: AppColor.getSubtitleTextColor(isDark),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'No other people yet',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColor.getTitleTextColor(isDark),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _buildSwitchRow(
    String title,
    bool value,
    ValueChanged<bool> onChanged,
    bool isDark,
  ) {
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
          Switch(
            value: value,
            activeColor: AppColor.primaryButton,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
