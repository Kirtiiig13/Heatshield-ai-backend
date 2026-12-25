/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class Worker implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Worker._({
    this.id,
    required this.name,
    required this.workerCode,
    required this.jobRole,
    required this.workload,
    required this.shiftDurationHours,
    required this.clothingPpe,
    required this.isAcclimatized,
    required this.hasShadeAccess,
    required this.hasWaterAccess,
    required this.createdAt,
  });

  factory Worker({
    int? id,
    required String name,
    required String workerCode,
    required String jobRole,
    required String workload,
    required int shiftDurationHours,
    required String clothingPpe,
    required bool isAcclimatized,
    required bool hasShadeAccess,
    required bool hasWaterAccess,
    required DateTime createdAt,
  }) = _WorkerImpl;

  factory Worker.fromJson(Map<String, dynamic> jsonSerialization) {
    return Worker(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      workerCode: jsonSerialization['workerCode'] as String,
      jobRole: jsonSerialization['jobRole'] as String,
      workload: jsonSerialization['workload'] as String,
      shiftDurationHours: jsonSerialization['shiftDurationHours'] as int,
      clothingPpe: jsonSerialization['clothingPpe'] as String,
      isAcclimatized: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isAcclimatized'],
      ),
      hasShadeAccess: _is.BoolJsonExtension.fromJson(
        jsonSerialization['hasShadeAccess'],
      ),
      hasWaterAccess: _is.BoolJsonExtension.fromJson(
        jsonSerialization['hasWaterAccess'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = WorkerTable();

  static const db = WorkerRepository._();

  @override
  int? id;

  String name;

  String workerCode;

  String jobRole;

  String workload;

  int shiftDurationHours;

  String clothingPpe;

  bool isAcclimatized;

  bool hasShadeAccess;

  bool hasWaterAccess;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Worker]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Worker copyWith({
    int? id,
    String? name,
    String? workerCode,
    String? jobRole,
    String? workload,
    int? shiftDurationHours,
    String? clothingPpe,
    bool? isAcclimatized,
    bool? hasShadeAccess,
    bool? hasWaterAccess,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Worker',
      if (id != null) 'id': id,
      'name': name,
      'workerCode': workerCode,
      'jobRole': jobRole,
      'workload': workload,
      'shiftDurationHours': shiftDurationHours,
      'clothingPpe': clothingPpe,
      'isAcclimatized': isAcclimatized,
      'hasShadeAccess': hasShadeAccess,
      'hasWaterAccess': hasWaterAccess,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Worker',
      if (id != null) 'id': id,
      'name': name,
      'workerCode': workerCode,
      'jobRole': jobRole,
      'workload': workload,
      'shiftDurationHours': shiftDurationHours,
      'clothingPpe': clothingPpe,
      'isAcclimatized': isAcclimatized,
      'hasShadeAccess': hasShadeAccess,
      'hasWaterAccess': hasWaterAccess,
      'createdAt': createdAt.toJson(),
    };
  }

  static WorkerInclude include() {
    return WorkerInclude._();
  }

  static WorkerIncludeList includeList({
    _is.WhereExpressionBuilder<WorkerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkerTable>? orderBy,
    _is.OrderByListBuilder<WorkerTable>? orderByList,
    WorkerInclude? include,
  }) {
    return WorkerIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Worker.t),
      orderByList: orderByList?.call(Worker.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkerImpl extends Worker {
  _WorkerImpl({
    int? id,
    required String name,
    required String workerCode,
    required String jobRole,
    required String workload,
    required int shiftDurationHours,
    required String clothingPpe,
    required bool isAcclimatized,
    required bool hasShadeAccess,
    required bool hasWaterAccess,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         workerCode: workerCode,
         jobRole: jobRole,
         workload: workload,
         shiftDurationHours: shiftDurationHours,
         clothingPpe: clothingPpe,
         isAcclimatized: isAcclimatized,
         hasShadeAccess: hasShadeAccess,
         hasWaterAccess: hasWaterAccess,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Worker]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Worker copyWith({
    Object? id = _Undefined,
    String? name,
    String? workerCode,
    String? jobRole,
    String? workload,
    int? shiftDurationHours,
    String? clothingPpe,
    bool? isAcclimatized,
    bool? hasShadeAccess,
    bool? hasWaterAccess,
    DateTime? createdAt,
  }) {
    return Worker(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      workerCode: workerCode ?? this.workerCode,
      jobRole: jobRole ?? this.jobRole,
      workload: workload ?? this.workload,
      shiftDurationHours: shiftDurationHours ?? this.shiftDurationHours,
      clothingPpe: clothingPpe ?? this.clothingPpe,
      isAcclimatized: isAcclimatized ?? this.isAcclimatized,
      hasShadeAccess: hasShadeAccess ?? this.hasShadeAccess,
      hasWaterAccess: hasWaterAccess ?? this.hasWaterAccess,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class WorkerUpdateTable extends _is.UpdateTable<WorkerTable> {
  WorkerUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> workerCode(String value) => _is.ColumnValue(
    table.workerCode,
    value,
  );

  _is.ColumnValue<String, String> jobRole(String value) => _is.ColumnValue(
    table.jobRole,
    value,
  );

  _is.ColumnValue<String, String> workload(String value) => _is.ColumnValue(
    table.workload,
    value,
  );

  _is.ColumnValue<int, int> shiftDurationHours(int value) => _is.ColumnValue(
    table.shiftDurationHours,
    value,
  );

  _is.ColumnValue<String, String> clothingPpe(String value) => _is.ColumnValue(
    table.clothingPpe,
    value,
  );

  _is.ColumnValue<bool, bool> isAcclimatized(bool value) => _is.ColumnValue(
    table.isAcclimatized,
    value,
  );

  _is.ColumnValue<bool, bool> hasShadeAccess(bool value) => _is.ColumnValue(
    table.hasShadeAccess,
    value,
  );

  _is.ColumnValue<bool, bool> hasWaterAccess(bool value) => _is.ColumnValue(
    table.hasWaterAccess,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class WorkerTable extends _is.Table<int?> {
  WorkerTable({super.tableRelation}) : super(tableName: 'workers') {
    updateTable = WorkerUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    workerCode = _is.ColumnString(
      'workerCode',
      this,
    );
    jobRole = _is.ColumnString(
      'jobRole',
      this,
    );
    workload = _is.ColumnString(
      'workload',
      this,
    );
    shiftDurationHours = _is.ColumnInt(
      'shiftDurationHours',
      this,
    );
    clothingPpe = _is.ColumnString(
      'clothingPpe',
      this,
    );
    isAcclimatized = _is.ColumnBool(
      'isAcclimatized',
      this,
    );
    hasShadeAccess = _is.ColumnBool(
      'hasShadeAccess',
      this,
    );
    hasWaterAccess = _is.ColumnBool(
      'hasWaterAccess',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final WorkerUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString workerCode;

  late final _is.ColumnString jobRole;

  late final _is.ColumnString workload;

  late final _is.ColumnInt shiftDurationHours;

  late final _is.ColumnString clothingPpe;

  late final _is.ColumnBool isAcclimatized;

  late final _is.ColumnBool hasShadeAccess;

  late final _is.ColumnBool hasWaterAccess;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    workerCode,
    jobRole,
    workload,
    shiftDurationHours,
    clothingPpe,
    isAcclimatized,
    hasShadeAccess,
    hasWaterAccess,
    createdAt,
  ];
}

class WorkerInclude extends _is.IncludeObject {
  WorkerInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Worker.t;
}

class WorkerIncludeList extends _is.IncludeList {
  WorkerIncludeList._({
    _is.WhereExpressionBuilder<WorkerTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Worker.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Worker.t;
}

class WorkerRepository {
  const WorkerRepository._();

  /// Returns a list of [Worker]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Worker>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkerTable>? orderBy,
    _is.OrderByListBuilder<WorkerTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Worker>(
      where: where?.call(Worker.t),
      orderBy: orderBy?.call(Worker.t),
      orderByList: orderByList?.call(Worker.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Worker]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Worker.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Worker>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkerTable>? orderBy,
    _is.OrderByListBuilder<WorkerTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Worker>(
      where: where?.call(Worker.t),
      orderBy: orderBy?.call(Worker.t),
      orderByList: orderByList?.call(Worker.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Worker] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Worker?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkerTable>? where,
    int? offset,
    _is.OrderByBuilder<WorkerTable>? orderBy,
    _is.OrderByListBuilder<WorkerTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Worker>(
      where: where?.call(Worker.t),
      orderBy: orderBy?.call(Worker.t),
      orderByList: orderByList?.call(Worker.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Worker] by its [id] or null if no such row exists.
  Future<Worker?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Worker>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Worker]s in the list and returns the inserted rows.
  ///
  /// The returned [Worker]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Worker>> insert(
    _is.DatabaseSession session,
    List<Worker> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Worker>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Worker] and returns the inserted row.
  ///
  /// The returned [Worker] will have its `id` field set.
  Future<Worker> insertRow(
    _is.DatabaseSession session,
    Worker row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Worker>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Worker]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Worker]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Worker>> upsert(
    _is.DatabaseSession session,
    List<Worker> rows, {
    required _is.ColumnSelections<WorkerTable> conflictColumns,
    _is.ColumnSelections<WorkerTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkerTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Worker>(
      rows,
      conflictColumns: conflictColumns(Worker.t),
      updateColumns: updateColumns?.call(Worker.t),
      updateWhere: updateWhere?.call(Worker.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Worker] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Worker] will have its `id` field set.
  Future<Worker?> upsertRow(
    _is.DatabaseSession session,
    Worker row, {
    required _is.ColumnSelections<WorkerTable> conflictColumns,
    _is.ColumnSelections<WorkerTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkerTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Worker>(
      row,
      conflictColumns: conflictColumns(Worker.t),
      updateColumns: updateColumns?.call(Worker.t),
      updateWhere: updateWhere?.call(Worker.t),
      transaction: transaction,
    );
  }

  /// Updates all [Worker]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Worker>> update(
    _is.DatabaseSession session,
    List<Worker> rows, {
    _is.ColumnSelections<WorkerTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Worker>(
      rows,
      columns: columns?.call(Worker.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Worker]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Worker> updateRow(
    _is.DatabaseSession session,
    Worker row, {
    _is.ColumnSelections<WorkerTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Worker>(
      row,
      columns: columns?.call(Worker.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Worker] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Worker?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<WorkerUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Worker>(
      id,
      columnValues: columnValues(Worker.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Worker]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Worker>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WorkerUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<WorkerTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkerTable>? orderBy,
    _is.OrderByListBuilder<WorkerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Worker>(
      columnValues: columnValues(Worker.t.updateTable),
      where: where(Worker.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Worker.t),
      orderByList: orderByList?.call(Worker.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Worker]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Worker>> delete(
    _is.DatabaseSession session,
    List<Worker> rows, {
    _is.OrderByBuilder<WorkerTable>? orderBy,
    _is.OrderByListBuilder<WorkerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Worker>(
      rows,
      orderBy: orderBy?.call(Worker.t),
      orderByList: orderByList?.call(Worker.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Worker].
  Future<Worker> deleteRow(
    _is.DatabaseSession session,
    Worker row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Worker>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Worker>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkerTable> where,
    _is.OrderByBuilder<WorkerTable>? orderBy,
    _is.OrderByListBuilder<WorkerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Worker>(
      where: where(Worker.t),
      orderBy: orderBy?.call(Worker.t),
      orderByList: orderByList?.call(Worker.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkerTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Worker>(
      where: where?.call(Worker.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Worker] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkerTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Worker>(
      where: where(Worker.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
