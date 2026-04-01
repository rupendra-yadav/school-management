// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FeesTable extends Fees with TableInfo<$FeesTable, Fee> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _studentNameMeta =
      const VerificationMeta('studentName');
  @override
  late final GeneratedColumn<String> studentName = GeneratedColumn<String>(
      'student_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
      'status', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, studentName, status];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fees';
  @override
  VerificationContext validateIntegrity(Insertable<Fee> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_name')) {
      context.handle(
          _studentNameMeta,
          studentName.isAcceptableOrUnknown(
              data['student_name']!, _studentNameMeta));
    } else if (isInserting) {
      context.missing(_studentNameMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Fee map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Fee(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      studentName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}student_name'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}status'])!,
    );
  }

  @override
  $FeesTable createAlias(String alias) {
    return $FeesTable(attachedDatabase, alias);
  }
}

class Fee extends DataClass implements Insertable<Fee> {
  final int id;
  final String studentName;
  final int status;
  const Fee(
      {required this.id, required this.studentName, required this.status});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_name'] = Variable<String>(studentName);
    map['status'] = Variable<int>(status);
    return map;
  }

  FeesCompanion toCompanion(bool nullToAbsent) {
    return FeesCompanion(
      id: Value(id),
      studentName: Value(studentName),
      status: Value(status),
    );
  }

  factory Fee.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Fee(
      id: serializer.fromJson<int>(json['id']),
      studentName: serializer.fromJson<String>(json['studentName']),
      status: serializer.fromJson<int>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentName': serializer.toJson<String>(studentName),
      'status': serializer.toJson<int>(status),
    };
  }

  Fee copyWith({int? id, String? studentName, int? status}) => Fee(
        id: id ?? this.id,
        studentName: studentName ?? this.studentName,
        status: status ?? this.status,
      );
  Fee copyWithCompanion(FeesCompanion data) {
    return Fee(
      id: data.id.present ? data.id.value : this.id,
      studentName:
          data.studentName.present ? data.studentName.value : this.studentName,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Fee(')
          ..write('id: $id, ')
          ..write('studentName: $studentName, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, studentName, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Fee &&
          other.id == this.id &&
          other.studentName == this.studentName &&
          other.status == this.status);
}

class FeesCompanion extends UpdateCompanion<Fee> {
  final Value<int> id;
  final Value<String> studentName;
  final Value<int> status;
  const FeesCompanion({
    this.id = const Value.absent(),
    this.studentName = const Value.absent(),
    this.status = const Value.absent(),
  });
  FeesCompanion.insert({
    this.id = const Value.absent(),
    required String studentName,
    required int status,
  })  : studentName = Value(studentName),
        status = Value(status);
  static Insertable<Fee> custom({
    Expression<int>? id,
    Expression<String>? studentName,
    Expression<int>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentName != null) 'student_name': studentName,
      if (status != null) 'status': status,
    });
  }

  FeesCompanion copyWith(
      {Value<int>? id, Value<String>? studentName, Value<int>? status}) {
    return FeesCompanion(
      id: id ?? this.id,
      studentName: studentName ?? this.studentName,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (studentName.present) {
      map['student_name'] = Variable<String>(studentName.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeesCompanion(')
          ..write('id: $id, ')
          ..write('studentName: $studentName, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $AttendanceTable extends Attendance
    with TableInfo<$AttendanceTable, AttendanceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttendanceTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _studentNameMeta =
      const VerificationMeta('studentName');
  @override
  late final GeneratedColumn<String> studentName = GeneratedColumn<String>(
      'student_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
      'status', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, studentName, status];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attendance';
  @override
  VerificationContext validateIntegrity(Insertable<AttendanceData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('student_name')) {
      context.handle(
          _studentNameMeta,
          studentName.isAcceptableOrUnknown(
              data['student_name']!, _studentNameMeta));
    } else if (isInserting) {
      context.missing(_studentNameMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttendanceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttendanceData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      studentName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}student_name'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}status'])!,
    );
  }

  @override
  $AttendanceTable createAlias(String alias) {
    return $AttendanceTable(attachedDatabase, alias);
  }
}

class AttendanceData extends DataClass implements Insertable<AttendanceData> {
  final int id;
  final String studentName;
  final int status;
  const AttendanceData(
      {required this.id, required this.studentName, required this.status});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['student_name'] = Variable<String>(studentName);
    map['status'] = Variable<int>(status);
    return map;
  }

  AttendanceCompanion toCompanion(bool nullToAbsent) {
    return AttendanceCompanion(
      id: Value(id),
      studentName: Value(studentName),
      status: Value(status),
    );
  }

  factory AttendanceData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttendanceData(
      id: serializer.fromJson<int>(json['id']),
      studentName: serializer.fromJson<String>(json['studentName']),
      status: serializer.fromJson<int>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'studentName': serializer.toJson<String>(studentName),
      'status': serializer.toJson<int>(status),
    };
  }

  AttendanceData copyWith({int? id, String? studentName, int? status}) =>
      AttendanceData(
        id: id ?? this.id,
        studentName: studentName ?? this.studentName,
        status: status ?? this.status,
      );
  AttendanceData copyWithCompanion(AttendanceCompanion data) {
    return AttendanceData(
      id: data.id.present ? data.id.value : this.id,
      studentName:
          data.studentName.present ? data.studentName.value : this.studentName,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceData(')
          ..write('id: $id, ')
          ..write('studentName: $studentName, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, studentName, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttendanceData &&
          other.id == this.id &&
          other.studentName == this.studentName &&
          other.status == this.status);
}

class AttendanceCompanion extends UpdateCompanion<AttendanceData> {
  final Value<int> id;
  final Value<String> studentName;
  final Value<int> status;
  const AttendanceCompanion({
    this.id = const Value.absent(),
    this.studentName = const Value.absent(),
    this.status = const Value.absent(),
  });
  AttendanceCompanion.insert({
    this.id = const Value.absent(),
    required String studentName,
    required int status,
  })  : studentName = Value(studentName),
        status = Value(status);
  static Insertable<AttendanceData> custom({
    Expression<int>? id,
    Expression<String>? studentName,
    Expression<int>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (studentName != null) 'student_name': studentName,
      if (status != null) 'status': status,
    });
  }

  AttendanceCompanion copyWith(
      {Value<int>? id, Value<String>? studentName, Value<int>? status}) {
    return AttendanceCompanion(
      id: id ?? this.id,
      studentName: studentName ?? this.studentName,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (studentName.present) {
      map['student_name'] = Variable<String>(studentName.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceCompanion(')
          ..write('id: $id, ')
          ..write('studentName: $studentName, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $SalariesTable extends Salaries with TableInfo<$SalariesTable, Salary> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalariesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _staffNameMeta =
      const VerificationMeta('staffName');
  @override
  late final GeneratedColumn<String> staffName = GeneratedColumn<String>(
      'staff_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
      'status', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, staffName, status];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'salaries';
  @override
  VerificationContext validateIntegrity(Insertable<Salary> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('staff_name')) {
      context.handle(_staffNameMeta,
          staffName.isAcceptableOrUnknown(data['staff_name']!, _staffNameMeta));
    } else if (isInserting) {
      context.missing(_staffNameMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Salary map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Salary(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      staffName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}staff_name'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}status'])!,
    );
  }

  @override
  $SalariesTable createAlias(String alias) {
    return $SalariesTable(attachedDatabase, alias);
  }
}

class Salary extends DataClass implements Insertable<Salary> {
  final int id;
  final String staffName;
  final int status;
  const Salary(
      {required this.id, required this.staffName, required this.status});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['staff_name'] = Variable<String>(staffName);
    map['status'] = Variable<int>(status);
    return map;
  }

  SalariesCompanion toCompanion(bool nullToAbsent) {
    return SalariesCompanion(
      id: Value(id),
      staffName: Value(staffName),
      status: Value(status),
    );
  }

  factory Salary.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Salary(
      id: serializer.fromJson<int>(json['id']),
      staffName: serializer.fromJson<String>(json['staffName']),
      status: serializer.fromJson<int>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'staffName': serializer.toJson<String>(staffName),
      'status': serializer.toJson<int>(status),
    };
  }

  Salary copyWith({int? id, String? staffName, int? status}) => Salary(
        id: id ?? this.id,
        staffName: staffName ?? this.staffName,
        status: status ?? this.status,
      );
  Salary copyWithCompanion(SalariesCompanion data) {
    return Salary(
      id: data.id.present ? data.id.value : this.id,
      staffName: data.staffName.present ? data.staffName.value : this.staffName,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Salary(')
          ..write('id: $id, ')
          ..write('staffName: $staffName, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, staffName, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Salary &&
          other.id == this.id &&
          other.staffName == this.staffName &&
          other.status == this.status);
}

class SalariesCompanion extends UpdateCompanion<Salary> {
  final Value<int> id;
  final Value<String> staffName;
  final Value<int> status;
  const SalariesCompanion({
    this.id = const Value.absent(),
    this.staffName = const Value.absent(),
    this.status = const Value.absent(),
  });
  SalariesCompanion.insert({
    this.id = const Value.absent(),
    required String staffName,
    required int status,
  })  : staffName = Value(staffName),
        status = Value(status);
  static Insertable<Salary> custom({
    Expression<int>? id,
    Expression<String>? staffName,
    Expression<int>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (staffName != null) 'staff_name': staffName,
      if (status != null) 'status': status,
    });
  }

  SalariesCompanion copyWith(
      {Value<int>? id, Value<String>? staffName, Value<int>? status}) {
    return SalariesCompanion(
      id: id ?? this.id,
      staffName: staffName ?? this.staffName,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (staffName.present) {
      map['staff_name'] = Variable<String>(staffName.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalariesCompanion(')
          ..write('id: $id, ')
          ..write('staffName: $staffName, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FeesTable fees = $FeesTable(this);
  late final $AttendanceTable attendance = $AttendanceTable(this);
  late final $SalariesTable salaries = $SalariesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [fees, attendance, salaries];
}

typedef $$FeesTableCreateCompanionBuilder = FeesCompanion Function({
  Value<int> id,
  required String studentName,
  required int status,
});
typedef $$FeesTableUpdateCompanionBuilder = FeesCompanion Function({
  Value<int> id,
  Value<String> studentName,
  Value<int> status,
});

class $$FeesTableFilterComposer extends Composer<_$AppDatabase, $FeesTable> {
  $$FeesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get studentName => $composableBuilder(
      column: $table.studentName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));
}

class $$FeesTableOrderingComposer extends Composer<_$AppDatabase, $FeesTable> {
  $$FeesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get studentName => $composableBuilder(
      column: $table.studentName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));
}

class $$FeesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeesTable> {
  $$FeesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get studentName => $composableBuilder(
      column: $table.studentName, builder: (column) => column);

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$FeesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FeesTable,
    Fee,
    $$FeesTableFilterComposer,
    $$FeesTableOrderingComposer,
    $$FeesTableAnnotationComposer,
    $$FeesTableCreateCompanionBuilder,
    $$FeesTableUpdateCompanionBuilder,
    (Fee, BaseReferences<_$AppDatabase, $FeesTable, Fee>),
    Fee,
    PrefetchHooks Function()> {
  $$FeesTableTableManager(_$AppDatabase db, $FeesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> studentName = const Value.absent(),
            Value<int> status = const Value.absent(),
          }) =>
              FeesCompanion(
            id: id,
            studentName: studentName,
            status: status,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String studentName,
            required int status,
          }) =>
              FeesCompanion.insert(
            id: id,
            studentName: studentName,
            status: status,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FeesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FeesTable,
    Fee,
    $$FeesTableFilterComposer,
    $$FeesTableOrderingComposer,
    $$FeesTableAnnotationComposer,
    $$FeesTableCreateCompanionBuilder,
    $$FeesTableUpdateCompanionBuilder,
    (Fee, BaseReferences<_$AppDatabase, $FeesTable, Fee>),
    Fee,
    PrefetchHooks Function()>;
typedef $$AttendanceTableCreateCompanionBuilder = AttendanceCompanion Function({
  Value<int> id,
  required String studentName,
  required int status,
});
typedef $$AttendanceTableUpdateCompanionBuilder = AttendanceCompanion Function({
  Value<int> id,
  Value<String> studentName,
  Value<int> status,
});

class $$AttendanceTableFilterComposer
    extends Composer<_$AppDatabase, $AttendanceTable> {
  $$AttendanceTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get studentName => $composableBuilder(
      column: $table.studentName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));
}

class $$AttendanceTableOrderingComposer
    extends Composer<_$AppDatabase, $AttendanceTable> {
  $$AttendanceTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get studentName => $composableBuilder(
      column: $table.studentName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));
}

class $$AttendanceTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttendanceTable> {
  $$AttendanceTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get studentName => $composableBuilder(
      column: $table.studentName, builder: (column) => column);

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$AttendanceTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AttendanceTable,
    AttendanceData,
    $$AttendanceTableFilterComposer,
    $$AttendanceTableOrderingComposer,
    $$AttendanceTableAnnotationComposer,
    $$AttendanceTableCreateCompanionBuilder,
    $$AttendanceTableUpdateCompanionBuilder,
    (
      AttendanceData,
      BaseReferences<_$AppDatabase, $AttendanceTable, AttendanceData>
    ),
    AttendanceData,
    PrefetchHooks Function()> {
  $$AttendanceTableTableManager(_$AppDatabase db, $AttendanceTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttendanceTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttendanceTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttendanceTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> studentName = const Value.absent(),
            Value<int> status = const Value.absent(),
          }) =>
              AttendanceCompanion(
            id: id,
            studentName: studentName,
            status: status,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String studentName,
            required int status,
          }) =>
              AttendanceCompanion.insert(
            id: id,
            studentName: studentName,
            status: status,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AttendanceTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AttendanceTable,
    AttendanceData,
    $$AttendanceTableFilterComposer,
    $$AttendanceTableOrderingComposer,
    $$AttendanceTableAnnotationComposer,
    $$AttendanceTableCreateCompanionBuilder,
    $$AttendanceTableUpdateCompanionBuilder,
    (
      AttendanceData,
      BaseReferences<_$AppDatabase, $AttendanceTable, AttendanceData>
    ),
    AttendanceData,
    PrefetchHooks Function()>;
typedef $$SalariesTableCreateCompanionBuilder = SalariesCompanion Function({
  Value<int> id,
  required String staffName,
  required int status,
});
typedef $$SalariesTableUpdateCompanionBuilder = SalariesCompanion Function({
  Value<int> id,
  Value<String> staffName,
  Value<int> status,
});

class $$SalariesTableFilterComposer
    extends Composer<_$AppDatabase, $SalariesTable> {
  $$SalariesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get staffName => $composableBuilder(
      column: $table.staffName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));
}

class $$SalariesTableOrderingComposer
    extends Composer<_$AppDatabase, $SalariesTable> {
  $$SalariesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get staffName => $composableBuilder(
      column: $table.staffName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));
}

class $$SalariesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalariesTable> {
  $$SalariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get staffName =>
      $composableBuilder(column: $table.staffName, builder: (column) => column);

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$SalariesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SalariesTable,
    Salary,
    $$SalariesTableFilterComposer,
    $$SalariesTableOrderingComposer,
    $$SalariesTableAnnotationComposer,
    $$SalariesTableCreateCompanionBuilder,
    $$SalariesTableUpdateCompanionBuilder,
    (Salary, BaseReferences<_$AppDatabase, $SalariesTable, Salary>),
    Salary,
    PrefetchHooks Function()> {
  $$SalariesTableTableManager(_$AppDatabase db, $SalariesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalariesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalariesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> staffName = const Value.absent(),
            Value<int> status = const Value.absent(),
          }) =>
              SalariesCompanion(
            id: id,
            staffName: staffName,
            status: status,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String staffName,
            required int status,
          }) =>
              SalariesCompanion.insert(
            id: id,
            staffName: staffName,
            status: status,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SalariesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SalariesTable,
    Salary,
    $$SalariesTableFilterComposer,
    $$SalariesTableOrderingComposer,
    $$SalariesTableAnnotationComposer,
    $$SalariesTableCreateCompanionBuilder,
    $$SalariesTableUpdateCompanionBuilder,
    (Salary, BaseReferences<_$AppDatabase, $SalariesTable, Salary>),
    Salary,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FeesTableTableManager get fees => $$FeesTableTableManager(_db, _db.fees);
  $$AttendanceTableTableManager get attendance =>
      $$AttendanceTableTableManager(_db, _db.attendance);
  $$SalariesTableTableManager get salaries =>
      $$SalariesTableTableManager(_db, _db.salaries);
}
