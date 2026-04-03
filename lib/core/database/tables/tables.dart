import 'package:drift/drift.dart';

// ── Students Table ────────────────────────────────────────────────────────────
class Students extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get className => text().named('class_name').withLength(min: 1, max: 20)();
  TextColumn get rollNumber => text().named('roll_number').withLength(min: 1, max: 20)();
  TextColumn get guardianName => text().named('guardian_name').withLength(min: 0, max: 100).withDefault(const Constant(''))();
  TextColumn get phone => text().withLength(min: 0, max: 20).withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime().named('created_at').withDefault(currentDateAndTime)();
}

// ── Attendance Table ──────────────────────────────────────────────────────────
// status: 0 = present, 1 = absent, 2 = late
class Attendance extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get studentId => integer().named('student_id').references(Students, #id)();
  DateTimeColumn get date => dateTime()();
  IntColumn get status => integer().withDefault(const Constant(0))();
}

// ── Notes Table ───────────────────────────────────────────────────────────────
class Notes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 200)();
  TextColumn get content => text().withDefault(const Constant(''))();
  TextColumn get color => text().withDefault(const Constant('#E3F2FD'))();
  DateTimeColumn get createdAt => dateTime().named('created_at').withDefault(currentDateAndTime)();
}
