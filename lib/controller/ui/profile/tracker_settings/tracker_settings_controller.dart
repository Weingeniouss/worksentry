// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrackerSettingsController extends GetxController {
  final TextEditingController maxInactiveTimeController =
      TextEditingController(text: '10');
  final TextEditingController nonProductiveTimeController =
      TextEditingController(text: '10');

  // Card 1: Desktop app
  final RxBool idleTracking = true.obs;
  final RxBool activityDescriptionRequired = false.obs;

  // Card 2: Pop-up alerts
  final RxBool usingNonProductiveApps = true.obs;
  final RxBool lateFromScheduleTime = false.obs;
  final RxBool lateFromScheduleTimeRequireReason = false.obs;

  final RxBool turnedOffEarlierThanScheduleTime = false.obs;
  final RxBool turnedOffEarlierRequireReason = false.obs;

  final RxBool trackerWasIdle = true.obs;
  final RxBool trackerWasIdleRequireReason = true.obs;

  final RxBool activityLowForMaxHours = false.obs;

  void toggleIdleTracking(bool value) {
    idleTracking.value = value;
  }

  void toggleActivityDescriptionRequired(bool value) {
    activityDescriptionRequired.value = value;
  }

  void toggleUsingNonProductiveApps(bool value) {
    usingNonProductiveApps.value = value;
  }

  void toggleLateFromScheduleTime(bool value) {
    lateFromScheduleTime.value = value;
  }

  void toggleTurnedOffEarlierThanScheduleTime(bool value) {
    turnedOffEarlierThanScheduleTime.value = value;
  }

  void toggleTrackerWasIdle(bool value) {
    trackerWasIdle.value = value;
  }

  void toggleActivityLowForMaxHours(bool value) {
    activityLowForMaxHours.value = value;
  }

  @override
  void onClose() {
    maxInactiveTimeController.dispose();
    nonProductiveTimeController.dispose();
    super.onClose();
  }
}
