class TrackedHoursModel {
  final String id;
  final String memberName;
  final String projectName;
  final String totalHours;

  TrackedHoursModel({
    required this.id,
    required this.memberName,
    required this.projectName,
    required this.totalHours,
  });

  static List<TrackedHoursModel> getMockTrackedHours() {
    return [
      TrackedHoursModel(
        id: '1',
        memberName: 'Arpit Radadiya',
        projectName: 'USST',
        totalHours: '21h 14m',
      ),
      TrackedHoursModel(
        id: '2',
        memberName: 'Arpit Radadiya',
        projectName: 'Veer Diamond',
        totalHours: '5h 02m',
      ),
      TrackedHoursModel(
        id: '3',
        memberName: 'Bhomil Rathod',
        projectName: 'Worksentry',
        totalHours: '7h 28m',
      ),
      TrackedHoursModel(
        id: '4',
        memberName: 'Bhomil Rathod',
        projectName: 'SVGJ',
        totalHours: '29h 46m',
      ),
      TrackedHoursModel(
        id: '5',
        memberName: 'Fiyusha Jain',
        projectName: 'Ratna',
        totalHours: '20h 22m',
      ),
      TrackedHoursModel(
        id: '6',
        memberName: 'Fiyusha Jain',
        projectName: 'Weingenious',
        totalHours: '24h 43m',
      ),
      TrackedHoursModel(
        id: '7',
        memberName: 'Harsh Patel',
        projectName: 'Worksentry',
        totalHours: '8h 28m',
      ),
      TrackedHoursModel(
        id: '8',
        memberName: 'Het Lodariya',
        projectName: 'TrueYou',
        totalHours: '36h 08m',
      ),
      TrackedHoursModel(
        id: '9',
        memberName: 'Kuldeep Singh',
        projectName: 'Ashth',
        totalHours: '33h 43m',
      ),
      TrackedHoursModel(
        id: '10',
        memberName: 'Kuldeep Singh',
        projectName: 'Kohira',
        totalHours: '1h 52m',
      ),
      TrackedHoursModel(
        id: '11',
        memberName: 'Mahesh Vadecha',
        projectName: 'Shashvat Jewels',
        totalHours: '6h 11m',
      ),
      TrackedHoursModel(
        id: '12',
        memberName: 'Tushar Kachariya',
        projectName: 'Elmire',
        totalHours: '3h 26m',
      ),
      TrackedHoursModel(
        id: '13',
        memberName: 'VedPrakash Pandey',
        projectName: 'USST',
        totalHours: '20h 10m',
      ),
      TrackedHoursModel(
        id: '14',
        memberName: 'VedPrakash Pandey',
        projectName: 'Ashth',
        totalHours: '15h 49m',
      ),
      TrackedHoursModel(
        id: '15',
        memberName: 'Yogesh Beldar',
        projectName: 'IBD',
        totalHours: '15h 03m',
      ),
      TrackedHoursModel(
        id: '16',
        memberName: 'Yogesh Beldar',
        projectName: 'USST',
        totalHours: '18h 29m',
      ),
    ];
  }
}

class TrackedAmountModel {
  final String id;
  final String memberName;
  final String projectName;
  final String totalAmount;

  TrackedAmountModel({
    required this.id,
    required this.memberName,
    required this.projectName,
    this.totalAmount = '₹0.00',
  });

  static List<TrackedAmountModel> getMockTrackedAmounts() {
    return [
      TrackedAmountModel(
        id: '1',
        memberName: 'Arpit Radadiya',
        projectName: 'USST',
      ),
      TrackedAmountModel(
        id: '2',
        memberName: 'Arpit Radadiya',
        projectName: 'Veer Diamond',
      ),
      TrackedAmountModel(
        id: '3',
        memberName: 'Bhomil Rathod',
        projectName: 'SVGJ',
      ),
      TrackedAmountModel(
        id: '4',
        memberName: 'Bhomil Rathod',
        projectName: 'Worksentry',
      ),
      TrackedAmountModel(
        id: '5',
        memberName: 'Fiyusha Jain',
        projectName: 'Ratna',
      ),
      TrackedAmountModel(
        id: '6',
        memberName: 'Mahesh Vadecha',
        projectName: 'Azzure',
      ),
      TrackedAmountModel(
        id: '7',
        memberName: 'Mahesh Vadecha',
        projectName: 'Classic Grown',
      ),
      TrackedAmountModel(
        id: '8',
        memberName: 'Mitanshi Mehta',
        projectName: 'Ashth',
      ),
      TrackedAmountModel(
        id: '9',
        memberName: 'Mitanshi Mehta',
        projectName: 'Rijori',
      ),
      TrackedAmountModel(
        id: '10',
        memberName: 'Mitanshi Mehta',
        projectName: 'Dummy',
      ),
      TrackedAmountModel(
        id: '11',
        memberName: 'VedPrakash Pandey',
        projectName: 'USST',
      ),
      TrackedAmountModel(
        id: '12',
        memberName: 'VedPrakash Pandey',
        projectName: 'Ashth',
      ),
      TrackedAmountModel(
        id: '13',
        memberName: 'Yogesh Beldar',
        projectName: 'USST',
      ),
      TrackedAmountModel(
        id: '14',
        memberName: 'Yogesh Beldar',
        projectName: 'IBD',
      ),
    ];
  }
}
