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

abstract class SafetyCheckIn
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SafetyCheckIn._({
    this.id,
    required this.workerId,
    required this.workerName,
    required this.workerCode,
    required this.symptoms,
    required this.severity,
    required this.hasWaterAccess,
    required this.hasTakenRestBreak,
    this.notes,
    required this.reportedAt,
  });

  factory SafetyCheckIn({
    int? id,
    required int workerId,
    required String workerName,
    required String workerCode,
    required String symptoms,
    required int severity,
    required bool hasWaterAccess,
    required bool hasTakenRestBreak,
    String? notes,
    required DateTime reportedAt,
  }) = _SafetyCheckInImpl;

  factory SafetyCheckIn.fromJson(Map<String, dynamic> jsonSerialization) {
    return SafetyCheckIn(
      id: jsonSerialization['id'] as int?,
      workerId: jsonSerialization['workerId'] as int,
      workerName: jsonSerialization['workerName'] as String,
      workerCode: jsonSerialization['workerCode'] as String,
      symptoms: jsonSerialization['symptoms'] as String,
      severity: jsonSerialization['severity'] as int,
      hasWaterAccess: _is.BoolJsonExtension.fromJson(
        jsonSerialization['hasWaterAccess'],
      ),
      hasTakenRestBreak: _is.BoolJsonExtension.fromJson(
        jsonSerialization['hasTakenRestBreak'],
      ),
      notes: jsonSerialization['notes'] as String?,
      reportedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['reportedAt'],
      ),
    );
  }

  static final t = SafetyCheckInTable();

  static const db = SafetyCheckInRepository._();

  @override
  int? id;

  int workerId;

  String workerName;

  String workerCode;

  String symptoms;

  int severity;

  bool hasWaterAccess;

  bool hasTakenRestBreak;

  String? notes;

  DateTime reportedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SafetyCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SafetyCheckIn copyWith({
    int? id,
    int? workerId,
    String? workerName,
    String? workerCode,
    String? symptoms,
    int? severity,
    bool? hasWaterAccess,
    bool? hasTakenRestBreak,
    String? notes,
    DateTime? reportedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SafetyCheckIn',
      if (id != null) 'id': id,
      'workerId': workerId,
      'workerName': workerName,
      'workerCode': workerCode,
      'symptoms': symptoms,
      'severity': severity,
      'hasWaterAccess': hasWaterAccess,
      'hasTakenRestBreak': hasTakenRestBreak,
      if (notes != null) 'notes': notes,
      'reportedAt': reportedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SafetyCheckIn',
      if (id != null) 'id': id,
      'workerId': workerId,
      'workerName': workerName,
      'workerCode': workerCode,
      'symptoms': symptoms,
      'severity': severity,
      'hasWaterAccess': hasWaterAccess,
      'hasTakenRestBreak': hasTakenRestBreak,
      if (notes != null) 'notes': notes,
      'reportedAt': reportedAt.toJson(),
    };
  }

  static SafetyCheckInInclude include() {
    return SafetyCheckInInclude._();
  }

  static SafetyCheckInIncludeList includeList({
    _is.WhereExpressionBuilder<SafetyCheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SafetyCheckInTable>? orderBy,
    _is.OrderByListBuilder<SafetyCheckInTable>? orderByList,
    SafetyCheckInInclude? include,
  }) {
    return SafetyCheckInIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SafetyCheckIn.t),
      orderByList: orderByList?.call(SafetyCheckIn.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SafetyCheckInImpl extends SafetyCheckIn {
  _SafetyCheckInImpl({
    int? id,
    required int workerId,
    required String workerName,
    required String workerCode,
    required String symptoms,
    required int severity,
    required bool hasWaterAccess,
    required bool hasTakenRestBreak,
    String? notes,
    required DateTime reportedAt,
  }) : super._(
         id: id,
         workerId: workerId,
         workerName: workerName,
         workerCode: workerCode,
         symptoms: symptoms,
         severity: severity,
         hasWaterAccess: hasWaterAccess,
         hasTakenRestBreak: hasTakenRestBreak,
         notes: notes,
         reportedAt: reportedAt,
       );

  /// Returns a shallow copy of this [SafetyCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SafetyCheckIn copyWith({
    Object? id = _Undefined,
    int? workerId,
    String? workerName,
    String? workerCode,
    String? symptoms,
    int? severity,
    bool? hasWaterAccess,
    bool? hasTakenRestBreak,
    Object? notes = _Undefined,
    DateTime? reportedAt,
  }) {
    return SafetyCheckIn(
      id: id is int? ? id : this.id,
      workerId: workerId ?? this.workerId,
      workerName: workerName ?? this.workerName,
      workerCode: workerCode ?? this.workerCode,
      symptoms: symptoms ?? this.symptoms,
      severity: severity ?? this.severity,
      hasWaterAccess: hasWaterAccess ?? this.hasWaterAccess,
      hasTakenRestBreak: hasTakenRestBreak ?? this.hasTakenRestBreak,
      notes: notes is String? ? notes : this.notes,
      reportedAt: reportedAt ?? this.reportedAt,
    );
  }
}

class SafetyCheckInUpdateTable extends _is.UpdateTable<SafetyCheckInTable> {
  SafetyCheckInUpdateTable(super.table);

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

  _is.ColumnValue<String, String> symptoms(String value) => _is.ColumnValue(
    table.symptoms,
    value,
  );

  _is.ColumnValue<int, int> severity(int value) => _is.ColumnValue(
    table.severity,
    value,
  );

  _is.ColumnValue<bool, bool> hasWaterAccess(bool value) => _is.ColumnValue(
    table.hasWaterAccess,
    value,
  );

  _is.ColumnValue<bool, bool> hasTakenRestBreak(bool value) => _is.ColumnValue(
    table.hasTakenRestBreak,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> reportedAt(DateTime value) =>
      _is.ColumnValue(
        table.reportedAt,
        value,
      );
}

class SafetyCheckInTable extends _is.Table<int?> {
  SafetyCheckInTable({super.tableRelation})
    : super(tableName: 'safety_check_ins') {
    updateTable = SafetyCheckInUpdateTable(this);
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
    symptoms = _is.ColumnString(
      'symptoms',
      this,
    );
    severity = _is.ColumnInt(
      'severity',
      this,
    );
    hasWaterAccess = _is.ColumnBool(
      'hasWaterAccess',
      this,
    );
    hasTakenRestBreak = _is.ColumnBool(
      'hasTakenRestBreak',
      this,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    reportedAt = _is.ColumnDateTime(
      'reportedAt',
      this,
    );
  }

  late final SafetyCheckInUpdateTable updateTable;

  late final _is.ColumnInt workerId;

  late final _is.ColumnString workerName;

  late final _is.ColumnString workerCode;

  late final _is.ColumnString symptoms;

  late final _is.ColumnInt severity;

  late final _is.ColumnBool hasWaterAccess;

  late final _is.ColumnBool hasTakenRestBreak;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime reportedAt;

  @override
  List<_is.Column> get columns => [
    id,
    workerId,
    workerName,
    workerCode,
    symptoms,
    severity,
    hasWaterAccess,
    hasTakenRestBreak,
    notes,
    reportedAt,
  ];
}

class SafetyCheckInInclude extends _is.IncludeObject {
  SafetyCheckInInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SafetyCheckIn.t;
}

class SafetyCheckInIncludeList extends _is.IncludeList {
  SafetyCheckInIncludeList._({
    _is.WhereExpressionBuilder<SafetyCheckInTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SafetyCheckIn.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SafetyCheckIn.t;
}

class SafetyCheckInRepository {
  const SafetyCheckInRepository._();

  /// Returns a list of [SafetyCheckIn]s matching the given query parameters.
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
  Future<List<SafetyCheckIn>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SafetyCheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SafetyCheckInTable>? orderBy,
    _is.OrderByListBuilder<SafetyCheckInTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SafetyCheckIn>(
      where: where?.call(SafetyCheckIn.t),
      orderBy: orderBy?.call(SafetyCheckIn.t),
      orderByList: orderByList?.call(SafetyCheckIn.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SafetyCheckIn]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SafetyCheckIn.t`.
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
  _ida.Stream<List<SafetyCheckIn>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SafetyCheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SafetyCheckInTable>? orderBy,
    _is.OrderByListBuilder<SafetyCheckInTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SafetyCheckIn>(
      where: where?.call(SafetyCheckIn.t),
      orderBy: orderBy?.call(SafetyCheckIn.t),
      orderByList: orderByList?.call(SafetyCheckIn.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SafetyCheckIn] matching the given query parameters.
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
  Future<SafetyCheckIn?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SafetyCheckInTable>? where,
    int? offset,
    _is.OrderByBuilder<SafetyCheckInTable>? orderBy,
    _is.OrderByListBuilder<SafetyCheckInTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SafetyCheckIn>(
      where: where?.call(SafetyCheckIn.t),
      orderBy: orderBy?.call(SafetyCheckIn.t),
      orderByList: orderByList?.call(SafetyCheckIn.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SafetyCheckIn] by its [id] or null if no such row exists.
  Future<SafetyCheckIn?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SafetyCheckIn>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SafetyCheckIn]s in the list and returns the inserted rows.
  ///
  /// The returned [SafetyCheckIn]s will have their `id` fields set.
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
  Future<List<SafetyCheckIn>> insert(
    _is.DatabaseSession session,
    List<SafetyCheckIn> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SafetyCheckIn>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SafetyCheckIn] and returns the inserted row.
  ///
  /// The returned [SafetyCheckIn] will have its `id` field set.
  Future<SafetyCheckIn> insertRow(
    _is.DatabaseSession session,
    SafetyCheckIn row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SafetyCheckIn>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SafetyCheckIn]s in the list and returns the resulting rows.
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
  /// The returned [SafetyCheckIn]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SafetyCheckIn>> upsert(
    _is.DatabaseSession session,
    List<SafetyCheckIn> rows, {
    required _is.ColumnSelections<SafetyCheckInTable> conflictColumns,
    _is.ColumnSelections<SafetyCheckInTable>? updateColumns,
    _is.WhereExpressionBuilder<SafetyCheckInTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SafetyCheckIn>(
      rows,
      conflictColumns: conflictColumns(SafetyCheckIn.t),
      updateColumns: updateColumns?.call(SafetyCheckIn.t),
      updateWhere: updateWhere?.call(SafetyCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SafetyCheckIn] and returns the resulting row.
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
  /// The returned [SafetyCheckIn] will have its `id` field set.
  Future<SafetyCheckIn?> upsertRow(
    _is.DatabaseSession session,
    SafetyCheckIn row, {
    required _is.ColumnSelections<SafetyCheckInTable> conflictColumns,
    _is.ColumnSelections<SafetyCheckInTable>? updateColumns,
    _is.WhereExpressionBuilder<SafetyCheckInTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SafetyCheckIn>(
      row,
      conflictColumns: conflictColumns(SafetyCheckIn.t),
      updateColumns: updateColumns?.call(SafetyCheckIn.t),
      updateWhere: updateWhere?.call(SafetyCheckIn.t),
      transaction: transaction,
    );
  }

  /// Updates all [SafetyCheckIn]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SafetyCheckIn>> update(
    _is.DatabaseSession session,
    List<SafetyCheckIn> rows, {
    _is.ColumnSelections<SafetyCheckInTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SafetyCheckIn>(
      rows,
      columns: columns?.call(SafetyCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SafetyCheckIn]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SafetyCheckIn> updateRow(
    _is.DatabaseSession session,
    SafetyCheckIn row, {
    _is.ColumnSelections<SafetyCheckInTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SafetyCheckIn>(
      row,
      columns: columns?.call(SafetyCheckIn.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SafetyCheckIn] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SafetyCheckIn?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SafetyCheckInUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SafetyCheckIn>(
      id,
      columnValues: columnValues(SafetyCheckIn.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SafetyCheckIn]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SafetyCheckIn>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SafetyCheckInUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SafetyCheckInTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SafetyCheckInTable>? orderBy,
    _is.OrderByListBuilder<SafetyCheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SafetyCheckIn>(
      columnValues: columnValues(SafetyCheckIn.t.updateTable),
      where: where(SafetyCheckIn.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SafetyCheckIn.t),
      orderByList: orderByList?.call(SafetyCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SafetyCheckIn]s in the list and returns the deleted rows.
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
  Future<List<SafetyCheckIn>> delete(
    _is.DatabaseSession session,
    List<SafetyCheckIn> rows, {
    _is.OrderByBuilder<SafetyCheckInTable>? orderBy,
    _is.OrderByListBuilder<SafetyCheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SafetyCheckIn>(
      rows,
      orderBy: orderBy?.call(SafetyCheckIn.t),
      orderByList: orderByList?.call(SafetyCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SafetyCheckIn].
  Future<SafetyCheckIn> deleteRow(
    _is.DatabaseSession session,
    SafetyCheckIn row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SafetyCheckIn>(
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
  Future<List<SafetyCheckIn>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SafetyCheckInTable> where,
    _is.OrderByBuilder<SafetyCheckInTable>? orderBy,
    _is.OrderByListBuilder<SafetyCheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SafetyCheckIn>(
      where: where(SafetyCheckIn.t),
      orderBy: orderBy?.call(SafetyCheckIn.t),
      orderByList: orderByList?.call(SafetyCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SafetyCheckInTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SafetyCheckIn>(
      where: where?.call(SafetyCheckIn.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SafetyCheckIn] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SafetyCheckInTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SafetyCheckIn>(
      where: where(SafetyCheckIn.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
