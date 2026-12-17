import 'package:worksentry/view/utils/app_string.dart';

class DesignationModel {
  final String id;
  final String title;
  final String description;
  final String membersText;

  DesignationModel({
    required this.id,
    required this.title,
    required this.description,
    required this.membersText,
  });

  static List<DesignationModel> getMockDesignations() {
    return [
      DesignationModel(
        id: '1',
        title: 'Accountant',
        description: 'Accountant Designation',
        membersText: AppString.addPeople,
      ),
      DesignationModel(
        id: '2',
        title: 'Accounts Executive',
        description: 'Accounts Executive Designation',
        membersText: AppString.addPeople,
      ),
      DesignationModel(
        id: '3',
        title: 'Admin Executive',
        description: 'Admin Executive Designation',
        membersText: AppString.addPeople,
      ),
      DesignationModel(
        id: '4',
        title: 'Backend Developer',
        description: 'Backend Developer Designation',
        membersText: '',
      ),
      DesignationModel(
        id: '5',
        title: 'Backend Lead',
        description: 'Backend Lead Designation',
        membersText: AppString.notVisible,
      ),
      DesignationModel(
        id: '6',
        title: 'Business Development Executive',
        description: 'Business Development Executive Designation',
        membersText: '',
      ),
      DesignationModel(
        id: '7',
        title: 'Business Development Manager',
        description: 'Business Development Manager Designation',
        membersText: '',
      ),
      DesignationModel(
        id: '8',
        title: 'Chief Executive Officer',
        description: 'Chief Executive Officer Designation',
        membersText: AppString.addPeople,
      ),
      DesignationModel(
        id: '9',
        title: 'Chief Operating Officer',
        description: 'Chief Operating Officer Designation',
        membersText: AppString.addPeople,
      ),
    ];
  }
}
