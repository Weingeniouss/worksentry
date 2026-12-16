// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/create_ticket_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/screen/menu/profile/projects/new_project/widgets/common_dropdown_field.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/widgets/common_button.dart';
import 'package:worksentry/view/utils/widgets/common_input_field.dart';
import 'package:worksentry/view/utils/widgets/common_scaffold.dart';

import 'widgets/create_ticket_header.dart';
import 'widgets/ticket_attachments_box.dart';

class CreateTicketScreen extends StatelessWidget {
  const CreateTicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CreateTicketController controller =
        Get.isRegistered<CreateTicketController>()
            ? Get.find<CreateTicketController>()
            : Get.put(CreateTicketController());
    final ThemeController themeController = Get.find<ThemeController>();

    return CommonScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Bar
          const CreateTicketHeader(),

          const SizedBox(height: 20),

          // Main Form Section Body
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Form Description
                  Obx(
                    () => Text(
                      AppString.createTicketSub,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColor.getSubtitleTextColor(
                          themeController.isDarkMode.value,
                        ),
                        height: 1.35,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Subject * Field
                  Obx(() {
                    final bool hasError =
                        controller.subjectErrorText.value.isNotEmpty;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonInputField(
                          label: AppString.subjectReq,
                          hintText: AppString.subjectHint,
                          controller: controller.subjectController,
                          borderColor: hasError ? AppColor.errorRed : null,
                        ),
                        if (hasError) ...[
                          const SizedBox(height: 6),
                          Text(
                            controller.subjectErrorText.value,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColor.errorRed,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ],
                    );
                  }),

                  const SizedBox(height: 16),

                  // Type Dropdown Field
                  Obx(
                    () => CommonDropdownField(
                      label: AppString.projectType,
                      valueText: controller.selectedType.value,
                      hintText: AppString.chooseTypeHint,
                      onTap: () {},
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Operating System Dropdown Field
                  Obx(
                    () => CommonDropdownField(
                      label: AppString.operatingSystem,
                      valueText: controller.selectedOS.value,
                      hintText: AppString.chooseSystemHint,
                      onTap: () {},
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Description * Field
                  CommonInputField(
                    label: AppString.ticketDescriptionReq,
                    hintText: AppString.ticketDescriptionHint,
                    controller: controller.descriptionController,
                  ),

                  const SizedBox(height: 20),

                  // Ticket Attachments Box
                  const TicketAttachmentsBox(),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Bottom Action Row (Cancel & Create ticket)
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
                    text: AppString.createTicketTitle,
                    onPressed: controller.createTicket,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
