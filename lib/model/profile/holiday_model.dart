class HolidayModel {
  final String id;
  final String title;
  final String date;
  final String type;
  final String appliesTo;

  HolidayModel({
    required this.id,
    required this.title,
    required this.date,
    required this.type,
    required this.appliesTo,
  });

  static List<HolidayModel> getMockHolidays() {
    return [];
  }
}
