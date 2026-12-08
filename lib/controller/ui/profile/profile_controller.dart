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
    if (option.title == AppString.projects || option.id == '2') {
      Get.toNamed(AppRoutes.projects);
      return;
    }

    if (option.title == AppString.invoices || option.id == '3') {
      Get.toNamed(AppRoutes.invoices);
      return;
    }

    AppToast.showInfo(
      title: option.title,
      description: 'Opening ${option.title} settings...',
    );
  }
}
