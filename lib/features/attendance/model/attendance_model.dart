enum AttendanceStatusType { present, absent, late }

extension AttendanceStatusTypeExt on AttendanceStatusType {
  int get dbValue {
    switch (this) {
      case AttendanceStatusType.present: return 0;
      case AttendanceStatusType.absent:  return 1;
      case AttendanceStatusType.late:    return 2;
    }
  }

  String get label {
    switch (this) {
      case AttendanceStatusType.present: return 'Present';
      case AttendanceStatusType.absent:  return 'Absent';
      case AttendanceStatusType.late:    return 'Late';
    }
  }

  static AttendanceStatusType fromDb(int value) {
    switch (value) {
      case 1:  return AttendanceStatusType.absent;
      case 2:  return AttendanceStatusType.late;
      default: return AttendanceStatusType.present;
    }
  }
}

class AttendanceModel {
  final int? id;
  final int studentId;
  final String studentName;
  final String studentClass;
  final DateTime date;
  final AttendanceStatusType status;

  const AttendanceModel({
    this.id,
    required this.studentId,
    required this.studentName,
    required this.studentClass,
    required this.date,
    required this.status,
  });

  AttendanceModel copyWith({AttendanceStatusType? status}) {
    return AttendanceModel(
      id: id,
      studentId: studentId,
      studentName: studentName,
      studentClass: studentClass,
      date: date,
      status: status ?? this.status,
    );
  }
}
