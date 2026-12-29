// ignore_for_file: deprecated_member_use
import 'package:get/get.dart';
import 'package:worksentry/model/menu/notification_model.dart';
import 'package:worksentry/view/utils/app_toast.dart';

class NotificationsController extends GetxController {
  final RxList<NotificationModel> notificationsList = <NotificationModel>[].obs;
  final RxInt selectedFilterIndex = 0.obs; // 0 = All, 1 = Unread

  @override
  void onInit() {
    super.onInit();
    notificationsList.assignAll(NotificationModel.getMockNotifications());
  }

  List<NotificationModel> get filteredNotifications {
    if (selectedFilterIndex.value == 1) {
      return notificationsList.where((n) => n.isUnread).toList();
    }
    return notificationsList;
  }

  int get unreadCount {
    return notificationsList.where((n) => n.isUnread).length;
  }

  void selectFilter(int index) {
    selectedFilterIndex.value = index;
  }

  void markAsRead(String id) {
    final idx = notificationsList.indexWhere((n) => n.id == id);
    if (idx != -1) {
      notificationsList[idx] = notificationsList[idx].copyWith(isUnread: false);
    }
  }

  void markAllAsRead() {
    notificationsList.value =
        notificationsList.map((n) => n.copyWith(isUnread: false)).toList();
    AppToast.showSuccess(
      title: 'Marked All as Read',
      description: 'All notifications updated.',
    );
  }

  void clearAll() {
    notificationsList.clear();
    AppToast.showInfo(
      title: 'Cleared',
      description: 'Notifications list cleared.',
    );
  }
}
