import 'package:worksentry/view/utils/app_string.dart';

class BreakModel {
  final String id;
  final String title;
  final String type;
  final String timeRange;
  final String duration;

  BreakModel({
    required this.id,
    required this.title,
    required this.type,
    required this.timeRange,
    required this.duration,
  });

  static List<BreakModel> getMockBreaks() {
    return [
      BreakModel(
        id: '1',
        title: 'Lunch Break',
        type: AppString.paid,
        timeRange: '1:30 PM – 2:00 PM',
        duration: '30 min',
      ),
      BreakModel(
        id: '2',
        title: 'Tea Break',
        type: AppString.paid,
        timeRange: '4:00 PM – 4:10 PM',
        duration: '10 min',
      ),
    ];
  }
}
