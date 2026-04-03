enum UserRole { admin, principal, teacher, accountant, staff }

extension UserRoleExtension on UserRole {
  String get label {
    switch (this) {
      case UserRole.admin:
        return 'Admin';
      case UserRole.principal:
        return 'Principal';
      case UserRole.teacher:
        return 'Teacher';
      case UserRole.accountant:
        return 'Accountant';
      case UserRole.staff:
        return 'Staff';
    }
  }

  String get icon {
    switch (this) {
      case UserRole.admin:
        return '👑';
      case UserRole.principal:
        return '🏫';
      case UserRole.teacher:
        return '📚';
      case UserRole.accountant:
        return '💰';
      case UserRole.staff:
        return '👤';
    }
  }

  List<String> get allowedModules {
    switch (this) {
      case UserRole.admin:
        return ['Fees', 'Expenses', 'Salary', 'Attendance', 'Engagement', 'Notes', 'Reports'];
      case UserRole.principal:
        return ['Attendance', 'Engagement', 'Notes', 'Reports'];
      case UserRole.teacher:
        return ['Attendance', 'Engagement', 'Notes'];
      case UserRole.accountant:
        return ['Fees', 'Expenses', 'Salary', 'Reports'];
      case UserRole.staff:
        return ['Attendance', 'Notes'];
    }
  }
}

class AppUser {
  final String name;
  final String phone;
  final UserRole role;
  final String school;

  const AppUser({
    required this.name,
    required this.phone,
    required this.role,
    required this.school,
  });
}

// Mock OTP → role mapping (phone → user)
final Map<String, AppUser> mockUsers = {
  '03001234567': const AppUser(
    name: 'Zafar Ahmed',
    phone: '03001234567',
    role: UserRole.admin,
    school: 'Bright Future School',
  ),
  '03111234567': const AppUser(
    name: 'Dr. Samina Malik',
    phone: '03111234567',
    role: UserRole.principal,
    school: 'Bright Future School',
  ),
  '03211234567': const AppUser(
    name: 'Usman Raza',
    phone: '03211234567',
    role: UserRole.teacher,
    school: 'Bright Future School',
  ),
  '03311234567': const AppUser(
    name: 'Nadia Baig',
    phone: '03311234567',
    role: UserRole.accountant,
    school: 'Bright Future School',
  ),
  '03411234567': const AppUser(
    name: 'Tariq Aziz',
    phone: '03411234567',
    role: UserRole.staff,
    school: 'Bright Future School',
  ),
};
