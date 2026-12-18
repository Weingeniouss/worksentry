class WorkloadWeeklyData {
  final String weekLabel;
  final String percentText;
  final String timeText;
  final bool isOverAllocated;
  final bool isUnderCapacity;
  final bool isZero;
  final bool isNoData;

  WorkloadWeeklyData({
    required this.weekLabel,
    required this.percentText,
    required this.timeText,
    this.isOverAllocated = false,
    this.isUnderCapacity = false,
    this.isZero = false,
    this.isNoData = false,
  });
}

class WorkloadMemberModel {
  final String id;
  final String name;
  final String totalPercentText;
  final String totalTimeText;
  final bool isOverTotal;
  final List<WorkloadWeeklyData> weeklyData;

  WorkloadMemberModel({
    required this.id,
    required this.name,
    required this.totalPercentText,
    required this.totalTimeText,
    this.isOverTotal = false,
    required this.weeklyData,
  });

  static List<WorkloadMemberModel> getMockWorkloadMembers() {
    return [
      WorkloadMemberModel(
        id: '1',
        name: 'Arpit Radadiya',
        totalPercentText: '87% total',
        totalTimeText: '143:23 / 165:45',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '↑ 104%',
            timeText: '39:42',
            isOverAllocated: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '65%',
            timeText: '27:25',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '85%',
            timeText: '36:15',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '94%',
            timeText: '40:01',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '2',
        name: 'Bhomil Rathod',
        totalPercentText: '91% total',
        totalTimeText: '142:20 / 157:15',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '↑ 107%',
            timeText: '45:21',
            isOverAllocated: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '94%',
            timeText: '39:57',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '73%',
            timeText: '30:56',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '88%',
            timeText: '26:06',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '3',
        name: 'Harsh Patel',
        totalPercentText: '92% total',
        totalTimeText: '157:12 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '99%',
            timeText: '42:04',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '81%',
            timeText: '34:21',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '93%',
            timeText: '39:43',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '97%',
            timeText: '41:04',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '4',
        name: 'Harsh Vyas',
        totalPercentText: '1677% total',
        totalTimeText: '142:35 / 8:30',
        isOverTotal: true,
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '–',
            timeText: '–',
            isNoData: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '–',
            timeText: '–',
            isNoData: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '–',
            timeText: '–',
            isNoData: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '↑ 351%',
            timeText: '29:50',
            isOverAllocated: true,
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '5',
        name: 'Het Lodariya',
        totalPercentText: '95% total',
        totalTimeText: '161:28 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '100%',
            timeText: '42:38',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '88%',
            timeText: '37:26',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '95%',
            timeText: '40:19',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '97%',
            timeText: '41:05',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '6',
        name: 'Ketan Mehta',
        totalPercentText: '0% total',
        totalTimeText: '0:00 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '7',
        name: 'Khemesh Soni',
        totalPercentText: '0% total',
        totalTimeText: '0:00 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '8',
        name: 'Kuldeep Singh',
        totalPercentText: '82% total',
        totalTimeText: '139:32 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '98%',
            timeText: '41:41',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '86%',
            timeText: '36:35',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '100%',
            timeText: '42:32',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '44%',
            timeText: '18:44',
            isUnderCapacity: true,
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '9',
        name: 'Mahesh Vadecha',
        totalPercentText: '94% total',
        totalTimeText: '151:52 / 161:30',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '100%',
            timeText: '42:40',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '87%',
            timeText: '37:11',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '91%',
            timeText: '38:53',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '97%',
            timeText: '33:08',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '10',
        name: 'Mitanshi Mehta',
        totalPercentText: '67% total',
        totalTimeText: '114:23 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '76%',
            timeText: '32:06',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '50%',
            timeText: '21:25',
            isUnderCapacity: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '73%',
            timeText: '31:05',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '70%',
            timeText: '29:47',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '11',
        name: 'Namrata Rathod',
        totalPercentText: '84% total',
        totalTimeText: '136:18 / 161:30',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '87%',
            timeText: '29:43',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '83%',
            timeText: '35:15',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '81%',
            timeText: '34:26',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '87%',
            timeText: '36:54',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '12',
        name: 'Nilesh Paradva',
        totalPercentText: '93% total',
        totalTimeText: '158:23 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '100%',
            timeText: '42:25',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '87%',
            timeText: '36:59',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '93%',
            timeText: '39:22',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '93%',
            timeText: '39:37',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '13',
        name: 'Pooja Jariwala',
        totalPercentText: '86% total',
        totalTimeText: '138:05 / 161:30',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '97%',
            timeText: '41:09',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '82%',
            timeText: '34:49',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '73%',
            timeText: '30:57',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '92%',
            timeText: '31:10',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '14',
        name: 'Pratham Desai',
        totalPercentText: '91% total',
        totalTimeText: '154:09 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '↑ 101%',
            timeText: '42:54',
            isOverAllocated: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '84%',
            timeText: '35:32',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '93%',
            timeText: '39:37',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '85%',
            timeText: '36:06',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '15',
        name: 'Shiwangi Agrawal',
        totalPercentText: '27% total',
        totalTimeText: '46:21 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '14%',
            timeText: '5:55',
            isUnderCapacity: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '35%',
            timeText: '14:46',
            isUnderCapacity: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '25%',
            timeText: '10:30',
            isUnderCapacity: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '36%',
            timeText: '15:10',
            isUnderCapacity: true,
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '16',
        name: 'Shubham Hingne',
        totalPercentText: '96% total',
        totalTimeText: '163:15 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '↑ 101%',
            timeText: '43:00',
            isOverAllocated: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '91%',
            timeText: '38:48',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '95%',
            timeText: '40:14',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '97%',
            timeText: '41:13',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '17',
        name: 'Smit Khalasi',
        totalPercentText: '91% total',
        totalTimeText: '154:46 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '97%',
            timeText: '41:22',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '83%',
            timeText: '35:10',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '91%',
            timeText: '38:49',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '93%',
            timeText: '39:25',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '18',
        name: 'Surbhi Soni',
        totalPercentText: '0% total',
        totalTimeText: '0:00 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '19',
        name: 'Test One',
        totalPercentText: '73% total',
        totalTimeText: '24:49 / 34:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '–',
            timeText: '–',
            isNoData: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '–',
            timeText: '–',
            isNoData: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '–',
            timeText: '–',
            isNoData: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '73%',
            timeText: '24:49',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '20',
        name: 'Tushar Kachariya',
        totalPercentText: '94% total',
        totalTimeText: '151:46 / 161:30',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '98%',
            timeText: '41:46',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '93%',
            timeText: '31:33',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '90%',
            timeText: '38:14',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '95%',
            timeText: '40:13',
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '21',
        name: 'Vats Mehta',
        totalPercentText: '0% total',
        totalTimeText: '0:00 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '0%',
            timeText: '0:00',
            isZero: true,
          ),
        ],
      ),
      WorkloadMemberModel(
        id: '22',
        name: 'VedPrakash Pandey',
        totalPercentText: '91% total',
        totalTimeText: '155:24 / 170:00',
        weeklyData: [
          WorkloadWeeklyData(
            weekLabel: 'Nov 23',
            percentText: '91%',
            timeText: '38:37',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Nov 30',
            percentText: '88%',
            timeText: '37:27',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 7',
            percentText: '91%',
            timeText: '38:50',
          ),
          WorkloadWeeklyData(
            weekLabel: 'Dec 14',
            percentText: '95%',
            timeText: '40:30',
          ),
        ],
      ),
    ];
  }
}
