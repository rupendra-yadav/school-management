import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../model/attendance_model.dart';

class AttendanceLocalSource {
  final AppDatabase _db;

  AttendanceLocalSource(this._db);

  // ── Get attendance for a specific date ────────────────────────────────────
  // Returns one record per student (joined with students table)
  Future<List<AttendanceModel>> getAttendanceForDate(DateTime date) async {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    // Get all students
    final allStudents = await _db.select(_db.students).get();

    // Get existing attendance rows for this date
    final existingRows = await (_db.select(_db.attendance)
          ..where((a) =>
              a.date.isBiggerOrEqualValue(startOfDay) &
              a.date.isSmallerThanValue(endOfDay)))
        .get();

    final existingMap = {for (final r in existingRows) r.studentId: r};

    // Build a record per student — default to present if no row yet
    return allStudents.map((s) {
      final row = existingMap[s.id];
      return AttendanceModel(
        id: row?.id,
        studentId: s.id,
        studentName: s.name,
        studentClass: s.className,
        date: date,
        status: row != null
            ? AttendanceStatusTypeExt.fromDb(row.status)
            : AttendanceStatusType.present,
      );
    }).toList();
  }

  // ── Save / upsert attendance record ──────────────────────────────────────
  Future<void> saveAttendance(AttendanceModel record) async {
    final startOfDay = DateTime(record.date.year, record.date.month, record.date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final existing = await (_db.select(_db.attendance)
          ..where((a) =>
              a.studentId.equals(record.studentId) &
              a.date.isBiggerOrEqualValue(startOfDay) &
              a.date.isSmallerThanValue(endOfDay)))
        .getSingleOrNull();

    if (existing == null) {
      await _db.into(_db.attendance).insert(
            AttendanceCompanion.insert(
              studentId: record.studentId,
              date: record.date,
              status: Value(record.status.dbValue),
            ),
          );
    } else {
      await (_db.update(_db.attendance)
            ..where((a) => a.id.equals(existing.id)))
          .write(AttendanceCompanion(status: Value(record.status.dbValue)));
    }
  }

  // ── Bulk save all records for a date ────────────────────────────────────
  Future<void> saveAllForDate(List<AttendanceModel> records) async {
    await _db.transaction(() async {
      for (final r in records) {
        await saveAttendance(r);
      }
    });
  }

  // ── Summary counts for a date ─────────────────────────────────────────────
  Future<Map<AttendanceStatusType, int>> getSummaryForDate(DateTime date) async {
    final records = await getAttendanceForDate(date);
    return {
      AttendanceStatusType.present:
          records.where((r) => r.status == AttendanceStatusType.present).length,
      AttendanceStatusType.absent:
          records.where((r) => r.status == AttendanceStatusType.absent).length,
      AttendanceStatusType.late:
          records.where((r) => r.status == AttendanceStatusType.late).length,
    };
  }
}
