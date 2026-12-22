// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/projects/new_project_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/attachments_upload_box.dart';
import 'widgets/common_dropdown_field.dart';
import 'widgets/financial_summary_card.dart';
import 'widgets/new_project_header.dart';

class NewProjectScreen extends StatelessWidget {
  const NewProjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NewProjectController controller = Get.isRegistered<NewProjectController>()
        ? Get.find<NewProjectController>()
        : Get.put(NewProjectController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const NewProjectHeader(),

          const SizedBox(height: 20),

          // Main Scrollable Form Body
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- 1. BASICS SECTION ---
                  _buildSectionHeader(
                    title: AppString.basicsHeader,
                    subtitle: AppString.basicsSub,
                    themeController: themeController,
                  ),
                  const SizedBox(height: 18),

                  CommonInputField(
                    label: AppString.projectNameReq,
                    hintText: AppString.projectNameHint,
                    controller: controller.projectNameController,
                  ),
                  const SizedBox(height: 16),

                  CommonInputField(
                    label: AppString.clientNameReq,
                    hintText: AppString.clientNameHint,
                    controller: controller.clientNameController,
                  ),
                  const SizedBox(height: 16),

                  Obx(
                    () => CommonDropdownField(
                      label: AppString.projectType,
                      valueText: controller.selectedType.value,
                      hintText: AppString.selectTypeHint,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 16),

                  Obx(
                    () => CommonDropdownField(
                      label: AppString.categoryType,
                      valueText: controller.selectedCategory.value,
                      hintText: AppString.selectCategoryHint,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 16),

                  Obx(
                    () => CommonDropdownField(
                      label: AppString.statusReq,
                      valueText: controller.selectedStatus.value,
                      hintText: AppString.active,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 16),

                  Obx(
                    () => CommonDropdownField(
                      label: AppString.manager,
                      valueText: controller.selectedManager.value,
                      hintText: AppString.selectManagerHint,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 16),

                  Obx(
                    () => CommonDropdownField(
                      label: AppString.screenshotMode,
                      valueText: controller.selectedScreenshotMode.value,
                      hintText: AppString.background,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 16),

                  CommonInputField(
                    label: AppString.techStack,
                    hintText: AppString.techStackHint,
                    controller: controller.techStackController,
                    helperText: AppString.techStackHelper,
                  ),
                  const SizedBox(height: 16),

                  CommonInputField(
                    label: AppString.description,
                    hintText: AppString.descriptionHint,
                    controller: controller.descriptionController,
                  ),

                  const SizedBox(height: 28),

                  // --- 2. TIMELINE SECTION ---
                  _buildSectionHeader(
                    title: AppString.timelineHeader,
                    subtitle: AppString.timelineSub,
                    themeController: themeController,
                  ),
                  const SizedBox(height: 18),

                  Obx(
                    () => CommonDropdownField(
                      label: AppString.startDateReq,
                      valueText: controller.startDate.value,
                      hintText: AppString.pickADayHint,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 16),

                  Obx(
                    () => CommonDropdownField(
                      label: AppString.internalCompletionDate,
                      valueText: controller.internalCompletionDate.value,
                      hintText: AppString.pickADayHint,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 16),

                  Obx(
                    () => CommonDropdownField(
                      label: AppString.deliveryDate,
                      valueText: controller.deliveryDate.value,
                      hintText: AppString.pickADayHint,
                      onTap: () {},
                    ),
                  ),

                  const SizedBox(height: 28),

                  // --- 3. BILLING & BUDGET SECTION ---
                  _buildSectionHeader(
                    title: AppString.billingBudgetHeader,
                    subtitle: AppString.billingBudgetSub,
                    themeController: themeController,
                  ),
                  const SizedBox(height: 18),

                  Obx(
                    () => CommonDropdownField(
                      label: AppString.billingType,
                      valueText: controller.selectedBillingType.value,
                      hintText: AppString.selectBillingTypeHint,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 16),

                  Obx(
                    () => CommonDropdownField(
                      label: AppString.costModel,
                      valueText: controller.selectedCostModel.value,
                      hintText: AppString.selectCostModelHint,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 16),

                  Obx(
                    () => CommonDropdownField(
                      label: AppString.billableCurrency,
                      valueText: controller.selectedCurrency.value,
                      hintText: 'INR',
                      onTap: () {},
                    ),
                  ),

                  const SizedBox(height: 28),

                  // --- 4. BUDGET ALERTS AND CONTROLS SECTION ---
                  _buildSectionHeader(
                    title: AppString.budgetAlertsHeader,
                    subtitle: '',
                    themeController: themeController,
                  ),
                  const SizedBox(height: 14),

                  CommonInputField(
                    label: AppString.budgetAlertThreshold,
                    hintText: '80 %',
                    controller: controller.budgetThresholdController,
                    helperText: AppString.notifyThresholdSub,
                  ),
                  const SizedBox(height: 16),

                  _buildCheckboxTile(
                    title: AppString.stopWorkAlert,
                    subtitle: AppString.pauseTrackingSub,
                    valueRx: controller.stopWorkOnAlertThreshold,
                    onChanged: controller.toggleStopWorkOnAlert,
                    themeController: themeController,
                  ),
                  const SizedBox(height: 14),

                  _buildCheckboxTile(
                    title: AppString.preventWorkOverBudget,
                    subtitle: AppString.blockTrackingSub,
                    valueRx: controller.preventWorkOverBudget,
                    onChanged: controller.togglePreventWorkOverBudget,
                    themeController: themeController,
                  ),

                  const SizedBox(height: 28),

                  // --- 5. TEAM SECTION ---
                  _buildSectionHeader(
                    title: AppString.teamHeader,
                    subtitle: AppString.teamSub,
                    themeController: themeController,
                  ),
                  const SizedBox(height: 18),

                  const FinancialSummaryCard(),

                  const SizedBox(height: 20),

                  Obx(
                    () => CommonDropdownField(
                      label: AppString.memberLabel,
                      valueText: controller.selectedMember.value,
                      hintText: AppString.selectMemberHint,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 16),

                  CommonInputField(
                    label: AppString.billingRateLabel,
                    hintText: AppString.enterBillingRateHint,
                    controller: controller.billingRateController,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),

                  CommonInputField(
                    label: AppString.estHoursLabel,
                    hintText: AppString.enterEstHoursHint,
                    controller: controller.estHoursController,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),

                  CommonInputField(
                    label: AppString.weeklyLimitLabel,
                    hintText: '40',
                    controller: controller.weeklyLimitController,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),

                  CommonInputField(
                    label: AppString.internalCostLabel,
                    hintText: AppString.enterInternalCostHint,
                    controller: controller.internalCostController,
                    keyboardType: TextInputType.number,
                    helperText: 'Est. cost —',
                  ),
                  const SizedBox(height: 14),

                  GestureDetector(
                    onTap: controller.onAddTeamMember,
                    child: const Text(
                      AppString.addTeamMemberLink,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColor.linkBlue,
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // --- 6. ATTACHMENTS SECTION ---
                  _buildSectionHeader(
                    title: AppString.attachmentsHeader,
                    subtitle: AppString.attachmentsSub,
                    themeController: themeController,
                  ),
                  const SizedBox(height: 16),

                  const AttachmentsUploadBox(),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // --- 7. BOTTOM ACTION BUTTONS ROW ---
          Padding(
            padding: const EdgeInsets.only(top: 12.0, bottom: 8.0),
            child: Row(
              children: [
                Expanded(
                  child: Center(
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Obx(
                        () => Text(
                          AppString.cancel,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColor.getSubtitleTextColor(
                              themeController.isDarkMode.value,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: CommonButton(
                    text: AppString.createProjectBtn,
                    onPressed: controller.createProject,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required String subtitle,
    required ThemeController themeController,
  }) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColor.getTitleTextColor(isDark),
              letterSpacing: -0.3,
            ),
          ),
          if (subtitle.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppColor.getSubtitleTextColor(isDark),
                height: 1.3,
              ),
            ),
          ],
        ],
      );
    });
  }

  Widget _buildCheckboxTile({
    required String title,
    required String subtitle,
    required RxBool valueRx,
    required ValueChanged<bool?> onChanged,
    required ThemeController themeController,
  }) {
    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColor.getCardColor(isDark),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColor.getInputBorderColor(isDark),
            width: 1.0,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Checkbox(
                value: valueRx.value,
                onChanged: onChanged,
                activeColor: AppColor.primaryButton,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                side: BorderSide(
                  color: AppColor.getInputBorderColor(isDark),
                  width: 1.5,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColor.getTitleTextColor(isDark),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColor.getSubtitleTextColor(isDark),
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
