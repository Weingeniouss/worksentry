// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:worksentry/controller/ui/profile/create_ticket_controller.dart';
import 'package:worksentry/controller/ui/theme/theme_controller.dart';
import 'package:worksentry/view/utils/app_color.dart';
import 'package:worksentry/view/utils/app_string.dart';

class TicketAttachmentsBox extends StatelessWidget {
  const TicketAttachmentsBox({super.key});

  @override
  Widget build(BuildContext context) {
    final CreateTicketController controller = Get.find<CreateTicketController>();
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final bool isDark = themeController.isDarkMode.value;

      return GestureDetector(
        onTap: controller.onAddAttachments,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          decoration: BoxDecoration(
            color: AppColor.getCardColor(isDark),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColor.getInputBorderColor(isDark),
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    '↑ ',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColor.linkBlue,
                    ),
                  ),
                  Text(
                    AppString.addAttachmentsLink,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColor.linkBlue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                AppString.attachmentsNote,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColor.getInputHintColor(isDark),
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
