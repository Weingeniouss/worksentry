import 'package:worksentry/view/utils/app_string.dart';

class AppsAndWebsitesModel {
  final String id;
  final String appName;
  final String projectName;
  final String productivity;
  final String memberName;
  final String duration;

  AppsAndWebsitesModel({
    required this.id,
    required this.appName,
    required this.projectName,
    required this.productivity,
    required this.memberName,
    required this.duration,
  });

  static List<AppsAndWebsitesModel> getMockAppsAndWebsites() {
    return [
      AppsAndWebsitesModel(
        id: '1',
        appName: 'go',
        projectName: 'Weingenious',
        productivity: AppString.productiveLabel,
        memberName: 'Harsh Patel',
        duration: '3h 59m',
      ),
      AppsAndWebsitesModel(
        id: '2',
        appName: 'go',
        projectName: 'USST',
        productivity: AppString.neutralLabel,
        memberName: 'VedPrakash Pandey',
        duration: '3h 44m',
      ),
      AppsAndWebsitesModel(
        id: '3',
        appName: 'sentry',
        projectName: 'Weingenious',
        productivity: AppString.productiveLabel,
        memberName: 'Harsh Patel',
        duration: '0h 04m',
      ),
      AppsAndWebsitesModel(
        id: '4',
        appName: 'go',
        projectName: 'Azzure',
        productivity: AppString.productiveLabel,
        memberName: 'Mahesh Vadecha',
        duration: '0h 57m',
      ),
      AppsAndWebsitesModel(
        id: '5',
        appName: 'Tab Switch',
        projectName: 'Aarunya',
        productivity: AppString.neutralLabel,
        memberName: 'Nilesh Paradva',
        duration: '0h 07m',
      ),
      AppsAndWebsitesModel(
        id: '6',
        appName: 'sentry',
        projectName: 'Ashth',
        productivity: AppString.productiveLabel,
        memberName: 'Kuldeep Singh',
        duration: '0h 04m',
      ),
      AppsAndWebsitesModel(
        id: '7',
        appName: 'v',
        projectName: 'Aarunya',
        productivity: AppString.productiveLabel,
        memberName: 'Nilesh Paradva',
        duration: '1h 25m',
      ),
      AppsAndWebsitesModel(
        id: '8',
        appName: 'go',
        projectName: 'Ashth',
        productivity: AppString.productiveLabel,
        memberName: 'Kuldeep Singh',
        duration: '0h 54m',
      ),
    ];
  }
}
