class PersonModel {
  final String id;
  final String memberName;
  final String? joinedDate;
  final String role;
  final String department;
  final String email;
  final String status;
  final String internalCost;
  final String billRate;
  final String projectsText;

  PersonModel({
    required this.id,
    required this.memberName,
    this.joinedDate,
    required this.role,
    required this.department,
    required this.email,
    required this.status,
    required this.internalCost,
    required this.billRate,
    required this.projectsText,
  });

  static List<PersonModel> getMockPeople() {
    return [
      PersonModel(
        id: '1',
        memberName: 'Arpit Radadiya',
        joinedDate: 'Joined Oct 2, 2026',
        role: 'Admin',
        department: 'Backend Development',
        email: 'arpit.r@weingenious.in',
        status: 'Active',
        internalCost: '₹0.00',
        billRate: '₹0.00',
        projectsText: 'Veer Diamond USST +4',
      ),
      PersonModel(
        id: '2',
        memberName: 'Bhomil Rathod',
        joinedDate: 'Joined Oct 2, 2026',
        role: 'Employee',
        department: 'Frontend Development',
        email: 'bhomil.r@weingenious.in',
        status: 'Active',
        internalCost: '₹0.00',
        billRate: '₹0.00',
        projectsText: 'Veer Diamond Orlove Diamonds +13',
      ),
      PersonModel(
        id: '3',
        memberName: 'Fiyusha Jain',
        role: 'Employee',
        department: 'UI/UX Design',
        email: 'fiyusha@weingenious.in',
        status: 'Active',
        internalCost: '₹0.00',
        billRate: '₹0.00',
        projectsText: 'Aarunya Georgia Carbon +7',
      ),
      PersonModel(
        id: '4',
        memberName: 'Harsh Patel',
        role: 'Employee',
        department: 'UI/UX Design',
        email: 'harsh.p@weingenious.in',
        status: 'Active',
        internalCost: '₹0.00',
        billRate: '₹0.00',
        projectsText: 'Orlove Diamonds Jhunjhunwala +16',
      ),
      PersonModel(
        id: '5',
        memberName: 'Harsh Vyas',
        role: 'Employee',
        department: 'Mobile App Development',
        email: 'harsh.v@weingenious.in',
        status: 'Not fully visible',
        internalCost: '—',
        billRate: '—',
        projectsText: 'Not visible',
      ),
      PersonModel(
        id: '6',
        memberName: 'Kuldeep Singh',
        role: 'Employee',
        department: 'Backend Development',
        email: 'kuldeep.s@weingenious.in',
        status: 'Active',
        internalCost: '₹0.00',
        billRate: '₹0.00',
        projectsText: 'Kohira Dummy +4',
      ),
      PersonModel(
        id: '7',
        memberName: 'Mahesh Vadecha',
        role: 'Employee',
        department: 'Frontend Development',
        email: 'mahesh.v@weingenious.in',
        status: 'Active',
        internalCost: '₹0.00',
        billRate: '₹0.00',
        projectsText: 'Shashvat Jewels Kohira +6',
      ),
    ];
  }
}
