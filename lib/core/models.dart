class SchoolClass {
  final int id;
  final String name;

  SchoolClass({required this.id, required this.name});

  factory SchoolClass.fromJson(Map<String, dynamic> json) {
    return SchoolClass(
      id: json['id'],
      name: json['name'],
    );
  }
}

class Section {
  final int id;
  final String name;
  final int classId;

  Section({required this.id, required this.name, required this.classId});

  factory Section.fromJson(Map<String, dynamic> json) {
    return Section(
      id: json['id'],
      name: json['name'],
      classId: json['class_id'],
    );
  }
}

class AttendanceRecord {
  String studentName;
  String status; // PRESENT, ABSENT

  AttendanceRecord({required this.studentName, this.status = 'PRESENT'});

  Map<String, dynamic> toJson() {
    return {
      'student_name': studentName,
      'status': status,
    };
  }
}
