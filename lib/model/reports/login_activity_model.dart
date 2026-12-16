class LoginActivityModel {
  final String id;
  final String memberName;
  final String date;
  final String time;
  final String ipAddress;
  final String appVersion;
  final String location;

  LoginActivityModel({
    required this.id,
    required this.memberName,
    required this.date,
    required this.time,
    required this.ipAddress,
    required this.appVersion,
    required this.location,
  });

  static List<LoginActivityModel> getMockLoginActivities() {
    return [
      LoginActivityModel(
        id: '1',
        memberName: 'Mitanshi Mehta',
        date: 'December 4, 2026',
        time: '13:24',
        ipAddress: '192.168.1.226',
        appVersion: '2.0.18',
        location: '5QHM+5P Surat, Gujarat, India',
      ),
      LoginActivityModel(
        id: '2',
        memberName: 'Shiwangi Agrawal',
        date: 'December 4, 2026',
        time: '13:22',
        ipAddress: '192.168.1.7',
        appVersion: '3.0.2',
        location: '—',
      ),
      LoginActivityModel(
        id: '3',
        memberName: 'Arpit Radadiya',
        date: 'December 4, 2026',
        time: '11:25',
        ipAddress: '192.168.1.170',
        appVersion: '3.0.2',
        location: '—',
      ),
      LoginActivityModel(
        id: '4',
        memberName: 'Namrata Rathod',
        date: 'December 4, 2026',
        time: '10:24',
        ipAddress: '—',
        appVersion: '—',
        location: '—',
      ),
      LoginActivityModel(
        id: '5',
        memberName: 'Yogesh Beldar',
        date: 'December 4, 2026',
        time: '10:08',
        ipAddress: '192.168.1.231',
        appVersion: '3.0.2',
        location: '—',
      ),
      LoginActivityModel(
        id: '6',
        memberName: 'Tushar Kachariya',
        date: 'December 4, 2026',
        time: '10:08',
        ipAddress: '192.168.1.62',
        appVersion: '3.0.1',
        location: '—',
      ),
      LoginActivityModel(
        id: '7',
        memberName: 'Smit Khalasi',
        date: 'December 4, 2026',
        time: '10:08',
        ipAddress: '192.168.1.188',
        appVersion: '3.0.2',
        location: '—',
      ),
      LoginActivityModel(
        id: '8',
        memberName: 'Pratham Desai',
        date: 'December 4, 2026',
        time: '10:08',
        ipAddress: '192.168.1.61',
        appVersion: '3.0.2',
        location: '—',
      ),
      LoginActivityModel(
        id: '9',
        memberName: 'Bhomil Rathod',
        date: 'December 4, 2026',
        time: '10:07',
        ipAddress: '172.23.208.1',
        appVersion: '3.0.2',
        location: '—',
      ),
    ];
  }
}
