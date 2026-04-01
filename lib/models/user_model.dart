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
        return [
          'Fees',
          'Expenses',
          'Salary',
          'Attendance',
          'Engagement',
          'Notes',
          'Reports'
        ];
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
  '9876543210': const AppUser(
    name: 'Rahul Sharma',
    phone: '9876543210',
    role: UserRole.admin,
    school: 'Sunrise Public School',
  ),
  '9123456780': const AppUser(
    name: 'Dr. Ananya Iyer',
    phone: '9123456780',
    role: UserRole.principal,
    school: 'Sunrise Public School',
  ),
  '9988776655': const AppUser(
    name: 'Vikram Singh',
    phone: '9988776655',
    role: UserRole.teacher,
    school: 'Sunrise Public School',
  ),
  '9090909090': const AppUser(
    name: 'Priya Mehta',
    phone: '9090909090',
    role: UserRole.accountant,
    school: 'Sunrise Public School',
  ),
  '9812345678': const AppUser(
    name: 'Arjun Patel',
    phone: '9812345678',
    role: UserRole.staff,
    school: 'Sunrise Public School',
  ),
};
