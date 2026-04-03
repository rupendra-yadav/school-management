import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../model/student_model.dart';

class StudentLocalSource {
  final AppDatabase _db;

  StudentLocalSource(this._db);

  // ── Map Drift row → domain model ──────────────────────────────────────────
  StudentModel _toModel(Student row) => StudentModel(
        id: row.id,
        name: row.name,
        className: row.className,
        rollNumber: row.rollNumber,
        guardianName: row.guardianName,
        phone: row.phone,
        createdAt: row.createdAt,
      );

  // ── Read all ──────────────────────────────────────────────────────────────
  Future<List<StudentModel>> getStudents() async {
    final rows = await _db.select(_db.students).get();
    rows.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return rows.map(_toModel).toList();
  }

  // ── Search by name or class ───────────────────────────────────────────────
  Future<List<StudentModel>> searchStudents(String query) async {
    final lower = query.toLowerCase();
    final rows = await (_db.select(_db.students)
          ..where((s) =>
              s.name.lower().contains(lower) |
              s.className.lower().contains(lower) |
              s.rollNumber.lower().contains(lower)))
        .get();
    return rows.map(_toModel).toList();
  }

  // ── Read single ───────────────────────────────────────────────────────────
  Future<StudentModel?> getStudentById(int id) async {
    final row = await (_db.select(_db.students)
          ..where((s) => s.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _toModel(row);
  }

  // ── Insert ────────────────────────────────────────────────────────────────
  Future<int> insertStudent(StudentModel student) async {
    return _db.into(_db.students).insert(
          StudentsCompanion.insert(
            name: student.name,
            className: student.className,
            rollNumber: student.rollNumber,
            guardianName: Value(student.guardianName),
            phone: Value(student.phone),
          ),
        );
  }

  // ── Update ────────────────────────────────────────────────────────────────
  Future<void> updateStudent(StudentModel student) async {
    await (_db.update(_db.students)
          ..where((s) => s.id.equals(student.id!)))
        .write(
      StudentsCompanion(
        name: Value(student.name),
        className: Value(student.className),
        rollNumber: Value(student.rollNumber),
        guardianName: Value(student.guardianName),
        phone: Value(student.phone),
      ),
    );
  }

  // ── Delete ────────────────────────────────────────────────────────────────
  Future<void> deleteStudent(int id) async {
    // Also delete related attendance records
    await (_db.delete(_db.attendance)
          ..where((a) => a.studentId.equals(id)))
        .go();
    await (_db.delete(_db.students)
          ..where((s) => s.id.equals(id)))
        .go();
  }

  // ── Count ─────────────────────────────────────────────────────────────────
  Future<int> getStudentCount() async {
    final count = await _db.students.count().getSingle();
    return count;
  }
}
