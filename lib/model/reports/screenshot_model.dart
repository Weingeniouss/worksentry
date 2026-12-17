import 'package:worksentry/view/utils/app_string.dart';

class ScreenshotItemModel {
  final String id;
  final String time;
  final String projectName;
  final String statusText;

  ScreenshotItemModel({
    required this.id,
    required this.time,
    required this.projectName,
    required this.statusText,
  });

  static List<ScreenshotItemModel> getMockScreenshots() {
    return [
      ScreenshotItemModel(
        id: '1',
        time: '11:00',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '2',
        time: '11:10',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '3',
        time: '11:20',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '4',
        time: '11:30',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '5',
        time: '11:40',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '6',
        time: '11:50',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '7',
        time: '12:00',
        projectName: 'Veer Diamond',
        statusText: AppString.idleTimeStatus,
      ),
      ScreenshotItemModel(
        id: '8',
        time: '12:10',
        projectName: 'Veer Diamond',
        statusText: AppString.idleTimeStatus,
      ),
      ScreenshotItemModel(
        id: '9',
        time: '12:20',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '10',
        time: '12:30',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '11',
        time: '12:40',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '12',
        time: '12:50',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '13',
        time: '17:00',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '14',
        time: '17:10',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '15',
        time: '17:20',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '16',
        time: '17:30',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '17',
        time: '17:40',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
      ScreenshotItemModel(
        id: '18',
        time: '17:50',
        projectName: 'Veer Diamond',
        statusText: AppString.captureUnavailable,
      ),
    ];
  }
}
