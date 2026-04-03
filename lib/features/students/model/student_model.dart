class StudentModel {
  final int? id;
  final String name;
  final String className;
  final String rollNumber;
  final String guardianName;
  final String phone;
  final DateTime? createdAt;

  const StudentModel({
    this.id,
    required this.name,
    required this.className,
    required this.rollNumber,
    this.guardianName = '',
    this.phone = '',
    this.createdAt,
  });

  StudentModel copyWith({
    int? id,
    String? name,
    String? className,
    String? rollNumber,
    String? guardianName,
    String? phone,
    DateTime? createdAt,
  }) {
    return StudentModel(
      id: id ?? this.id,
      name: name ?? this.name,
      className: className ?? this.className,
      rollNumber: rollNumber ?? this.rollNumber,
      guardianName: guardianName ?? this.guardianName,
      phone: phone ?? this.phone,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
