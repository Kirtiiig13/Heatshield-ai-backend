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

abstract class ShiftPlan
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ShiftPlan._({
    this.id,
    required this.workerId,
    required this.workerName,
    required this.workerCode,
    required this.shiftDate,
    required this.startTimeMinutes,
    required this.shiftHours,
    required this.breakIntervalMinutes,
    required this.breakDurationMinutes,
    required this.createdAt,
  });

  factory ShiftPlan({
    int? id,
    required int workerId,
    required String workerName,
    required String workerCode,
    required DateTime shiftDate,
    required int startTimeMinutes,
    required int shiftHours,
    required int breakIntervalMinutes,
    required int breakDurationMinutes,
    required DateTime createdAt,
  }) = _ShiftPlanImpl;

  factory ShiftPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return ShiftPlan(
      id: jsonSerialization['id'] as int?,
      workerId: jsonSerialization['workerId'] as int,
      workerName: jsonSerialization['workerName'] as String,
      workerCode: jsonSerialization['workerCode'] as String,
      shiftDate: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['shiftDate'],
      ),
      startTimeMinutes: jsonSerialization['startTimeMinutes'] as int,
      shiftHours: jsonSerialization['shiftHours'] as int,
      breakIntervalMinutes: jsonSerialization['breakIntervalMinutes'] as int,
      breakDurationMinutes: jsonSerialization['breakDurationMinutes'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ShiftPlanTable();

  static const db = ShiftPlanRepository._();

  @override
  int? id;

  int workerId;

  String workerName;

  String workerCode;

  DateTime shiftDate;

  int startTimeMinutes;

  int shiftHours;

  int breakIntervalMinutes;

  int breakDurationMinutes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ShiftPlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ShiftPlan copyWith({
    int? id,
    int? workerId,
    String? workerName,
    String? workerCode,
    DateTime? shiftDate,
    int? startTimeMinutes,
    int? shiftHours,
    int? breakIntervalMinutes,
    int? breakDurationMinutes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ShiftPlan',
      if (id != null) 'id': id,
      'workerId': workerId,
      'workerName': workerName,
      'workerCode': workerCode,
      'shiftDate': shiftDate.toJson(),
      'startTimeMinutes': startTimeMinutes,
      'shiftHours': shiftHours,
      'breakIntervalMinutes': breakIntervalMinutes,
      'breakDurationMinutes': breakDurationMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ShiftPlan',
      if (id != null) 'id': id,
      'workerId': workerId,
      'workerName': workerName,
      'workerCode': workerCode,
      'shiftDate': shiftDate.toJson(),
      'startTimeMinutes': startTimeMinutes,
      'shiftHours': shiftHours,
      'breakIntervalMinutes': breakIntervalMinutes,
      'breakDurationMinutes': breakDurationMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  static ShiftPlanInclude include() {
    return ShiftPlanInclude._();
  }

  static ShiftPlanIncludeList includeList({
    _is.WhereExpressionBuilder<ShiftPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShiftPlanTable>? orderBy,
    _is.OrderByListBuilder<ShiftPlanTable>? orderByList,
    ShiftPlanInclude? include,
  }) {
    return ShiftPlanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ShiftPlan.t),
      orderByList: orderByList?.call(ShiftPlan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ShiftPlanImpl extends ShiftPlan {
  _ShiftPlanImpl({
    int? id,
    required int workerId,
    required String workerName,
    required String workerCode,
    required DateTime shiftDate,
    required int startTimeMinutes,
    required int shiftHours,
    required int breakIntervalMinutes,
    required int breakDurationMinutes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         workerId: workerId,
         workerName: workerName,
         workerCode: workerCode,
         shiftDate: shiftDate,
         startTimeMinutes: startTimeMinutes,
         shiftHours: shiftHours,
         breakIntervalMinutes: breakIntervalMinutes,
         breakDurationMinutes: breakDurationMinutes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ShiftPlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ShiftPlan copyWith({
    Object? id = _Undefined,
    int? workerId,
    String? workerName,
    String? workerCode,
    DateTime? shiftDate,
    int? startTimeMinutes,
    int? shiftHours,
    int? breakIntervalMinutes,
    int? breakDurationMinutes,
    DateTime? createdAt,
  }) {
    return ShiftPlan(
      id: id is int? ? id : this.id,
      workerId: workerId ?? this.workerId,
      workerName: workerName ?? this.workerName,
      workerCode: workerCode ?? this.workerCode,
      shiftDate: shiftDate ?? this.shiftDate,
      startTimeMinutes: startTimeMinutes ?? this.startTimeMinutes,
      shiftHours: shiftHours ?? this.shiftHours,
      breakIntervalMinutes: breakIntervalMinutes ?? this.breakIntervalMinutes,
      breakDurationMinutes: breakDurationMinutes ?? this.breakDurationMinutes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ShiftPlanUpdateTable extends _is.UpdateTable<ShiftPlanTable> {
  ShiftPlanUpdateTable(super.table);

  _is.ColumnValue<int, int> workerId(int value) => _is.ColumnValue(
    table.workerId,
    value,
  );

  _is.ColumnValue<String, String> workerName(String value) => _is.ColumnValue(
    table.workerName,
    value,
  );

  _is.ColumnValue<String, String> workerCode(String value) => _is.ColumnValue(
    table.workerCode,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> shiftDate(DateTime value) =>
      _is.ColumnValue(
        table.shiftDate,
        value,
      );

  _is.ColumnValue<int, int> startTimeMinutes(int value) => _is.ColumnValue(
    table.startTimeMinutes,
    value,
  );

  _is.ColumnValue<int, int> shiftHours(int value) => _is.ColumnValue(
    table.shiftHours,
    value,
  );

  _is.ColumnValue<int, int> breakIntervalMinutes(int value) => _is.ColumnValue(
    table.breakIntervalMinutes,
    value,
  );

  _is.ColumnValue<int, int> breakDurationMinutes(int value) => _is.ColumnValue(
    table.breakDurationMinutes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ShiftPlanTable extends _is.Table<int?> {
  ShiftPlanTable({super.tableRelation}) : super(tableName: 'shift_plans') {
    updateTable = ShiftPlanUpdateTable(this);
    workerId = _is.ColumnInt(
      'workerId',
      this,
    );
    workerName = _is.ColumnString(
      'workerName',
      this,
    );
    workerCode = _is.ColumnString(
      'workerCode',
      this,
    );
    shiftDate = _is.ColumnDateTime(
      'shiftDate',
      this,
    );
    startTimeMinutes = _is.ColumnInt(
      'startTimeMinutes',
      this,
    );
    shiftHours = _is.ColumnInt(
      'shiftHours',
      this,
    );
    breakIntervalMinutes = _is.ColumnInt(
      'breakIntervalMinutes',
      this,
    );
    breakDurationMinutes = _is.ColumnInt(
      'breakDurationMinutes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ShiftPlanUpdateTable updateTable;

  late final _is.ColumnInt workerId;

  late final _is.ColumnString workerName;

  late final _is.ColumnString workerCode;

  late final _is.ColumnDateTime shiftDate;

  late final _is.ColumnInt startTimeMinutes;

  late final _is.ColumnInt shiftHours;

  late final _is.ColumnInt breakIntervalMinutes;

  late final _is.ColumnInt breakDurationMinutes;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    workerId,
    workerName,
    workerCode,
    shiftDate,
    startTimeMinutes,
    shiftHours,
    breakIntervalMinutes,
    breakDurationMinutes,
    createdAt,
  ];
}

class ShiftPlanInclude extends _is.IncludeObject {
  ShiftPlanInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ShiftPlan.t;
}

class ShiftPlanIncludeList extends _is.IncludeList {
  ShiftPlanIncludeList._({
    _is.WhereExpressionBuilder<ShiftPlanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ShiftPlan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ShiftPlan.t;
}

class ShiftPlanRepository {
  const ShiftPlanRepository._();

  /// Returns a list of [ShiftPlan]s matching the given query parameters.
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
  Future<List<ShiftPlan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShiftPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShiftPlanTable>? orderBy,
    _is.OrderByListBuilder<ShiftPlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ShiftPlan>(
      where: where?.call(ShiftPlan.t),
      orderBy: orderBy?.call(ShiftPlan.t),
      orderByList: orderByList?.call(ShiftPlan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ShiftPlan]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ShiftPlan.t`.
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
  _ida.Stream<List<ShiftPlan>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShiftPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShiftPlanTable>? orderBy,
    _is.OrderByListBuilder<ShiftPlanTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ShiftPlan>(
      where: where?.call(ShiftPlan.t),
      orderBy: orderBy?.call(ShiftPlan.t),
      orderByList: orderByList?.call(ShiftPlan.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ShiftPlan] matching the given query parameters.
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
  Future<ShiftPlan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShiftPlanTable>? where,
    int? offset,
    _is.OrderByBuilder<ShiftPlanTable>? orderBy,
    _is.OrderByListBuilder<ShiftPlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ShiftPlan>(
      where: where?.call(ShiftPlan.t),
      orderBy: orderBy?.call(ShiftPlan.t),
      orderByList: orderByList?.call(ShiftPlan.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ShiftPlan] by its [id] or null if no such row exists.
  Future<ShiftPlan?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ShiftPlan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ShiftPlan]s in the list and returns the inserted rows.
  ///
  /// The returned [ShiftPlan]s will have their `id` fields set.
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
  Future<List<ShiftPlan>> insert(
    _is.DatabaseSession session,
    List<ShiftPlan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ShiftPlan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ShiftPlan] and returns the inserted row.
  ///
  /// The returned [ShiftPlan] will have its `id` field set.
  Future<ShiftPlan> insertRow(
    _is.DatabaseSession session,
    ShiftPlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ShiftPlan>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ShiftPlan]s in the list and returns the resulting rows.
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
  /// The returned [ShiftPlan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShiftPlan>> upsert(
    _is.DatabaseSession session,
    List<ShiftPlan> rows, {
    required _is.ColumnSelections<ShiftPlanTable> conflictColumns,
    _is.ColumnSelections<ShiftPlanTable>? updateColumns,
    _is.WhereExpressionBuilder<ShiftPlanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ShiftPlan>(
      rows,
      conflictColumns: conflictColumns(ShiftPlan.t),
      updateColumns: updateColumns?.call(ShiftPlan.t),
      updateWhere: updateWhere?.call(ShiftPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ShiftPlan] and returns the resulting row.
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
  /// The returned [ShiftPlan] will have its `id` field set.
  Future<ShiftPlan?> upsertRow(
    _is.DatabaseSession session,
    ShiftPlan row, {
    required _is.ColumnSelections<ShiftPlanTable> conflictColumns,
    _is.ColumnSelections<ShiftPlanTable>? updateColumns,
    _is.WhereExpressionBuilder<ShiftPlanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ShiftPlan>(
      row,
      conflictColumns: conflictColumns(ShiftPlan.t),
      updateColumns: updateColumns?.call(ShiftPlan.t),
      updateWhere: updateWhere?.call(ShiftPlan.t),
      transaction: transaction,
    );
  }

  /// Updates all [ShiftPlan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShiftPlan>> update(
    _is.DatabaseSession session,
    List<ShiftPlan> rows, {
    _is.ColumnSelections<ShiftPlanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ShiftPlan>(
      rows,
      columns: columns?.call(ShiftPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ShiftPlan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ShiftPlan> updateRow(
    _is.DatabaseSession session,
    ShiftPlan row, {
    _is.ColumnSelections<ShiftPlanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ShiftPlan>(
      row,
      columns: columns?.call(ShiftPlan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ShiftPlan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ShiftPlan?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ShiftPlanUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ShiftPlan>(
      id,
      columnValues: columnValues(ShiftPlan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ShiftPlan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ShiftPlan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ShiftPlanUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ShiftPlanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ShiftPlanTable>? orderBy,
    _is.OrderByListBuilder<ShiftPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ShiftPlan>(
      columnValues: columnValues(ShiftPlan.t.updateTable),
      where: where(ShiftPlan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ShiftPlan.t),
      orderByList: orderByList?.call(ShiftPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ShiftPlan]s in the list and returns the deleted rows.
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
  Future<List<ShiftPlan>> delete(
    _is.DatabaseSession session,
    List<ShiftPlan> rows, {
    _is.OrderByBuilder<ShiftPlanTable>? orderBy,
    _is.OrderByListBuilder<ShiftPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ShiftPlan>(
      rows,
      orderBy: orderBy?.call(ShiftPlan.t),
      orderByList: orderByList?.call(ShiftPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ShiftPlan].
  Future<ShiftPlan> deleteRow(
    _is.DatabaseSession session,
    ShiftPlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ShiftPlan>(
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
  Future<List<ShiftPlan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ShiftPlanTable> where,
    _is.OrderByBuilder<ShiftPlanTable>? orderBy,
    _is.OrderByListBuilder<ShiftPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ShiftPlan>(
      where: where(ShiftPlan.t),
      orderBy: orderBy?.call(ShiftPlan.t),
      orderByList: orderByList?.call(ShiftPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ShiftPlanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ShiftPlan>(
      where: where?.call(ShiftPlan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ShiftPlan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ShiftPlanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ShiftPlan>(
      where: where(ShiftPlan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
