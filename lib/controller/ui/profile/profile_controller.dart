// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';
import 'package:worksentry/model/profile/profile_option_model.dart';
import 'package:worksentry/routes/app_routes.dart';
import 'package:worksentry/view/utils/app_string.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class ProfileController extends GetxController {
  final RxList<ProfileOptionModel> workspaceOptions = <ProfileOptionModel>[].obs;
  final RxList<ProfileOptionModel> administrationOptions = <ProfileOptionModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    workspaceOptions.assignAll(ProfileOptionModel.getWorkspaceOptions());
    administrationOptions.assignAll(ProfileOptionModel.getAdministrationOptions());
  }

  void onOptionTap(ProfileOptionModel option) {
    if (option.title == AppString.peopleAndTeams || option.id == '1') {
      Get.toNamed(AppRoutes.people);
      return;
    }

    if (option.title == AppString.projects || option.id == '2') {
      Get.toNamed(AppRoutes.projects);
      return;
    }

    if (option.title == AppString.invoices || option.id == '3') {
      Get.toNamed(AppRoutes.invoices);
      return;
    }

    if (option.title == AppString.designations || option.id == '4') {
      Get.toNamed(AppRoutes.designations);
      return;
    }

    if (option.title == AppString.holidays || option.id == '6') {
      Get.toNamed(AppRoutes.holidays);
      return;
    }

    if (option.title == AppString.breaks || option.id == '7') {
      Get.toNamed(AppRoutes.breaks);
      return;
    }

    if (option.title == AppString.supportAndTickets || option.id == '8') {
      Get.toNamed(AppRoutes.supportTickets);
      return;
    }

    AppToast.showInfo(
      title: option.title,
      description: 'Opening ${option.title} settings...',
    );
  }
}
