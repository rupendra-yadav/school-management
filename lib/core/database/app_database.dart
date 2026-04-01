import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Fees extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get studentName => text()();
  IntColumn get status => integer()();
}

class Attendance extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get studentName => text()();
  IntColumn get status => integer()();
}

class Salaries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get staffName => text()();
  IntColumn get status => integer()();
}

@DriftDatabase(tables: [Fees, Attendance, Salaries])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Stream<List<Fee>> watchFees() => select(fees).watch();

  Stream<List<AttendanceData>> watchAttendance() => select(attendance).watch();

  Stream<List<Salary>> watchSalaries() => select(salaries).watch();

  Future<void> insertDummyFees() async {
    await into(fees).insert(
      FeesCompanion.insert(
        studentName: 'Ravi',
        status: 0,
      ),
    );

    await into(fees).insert(
      FeesCompanion.insert(
        studentName: 'Aman',
        status: 1,
      ),
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(
      p.join(dir.path, 'school_manager.sqlite'),
    );

    return NativeDatabase(file);
  });
}
