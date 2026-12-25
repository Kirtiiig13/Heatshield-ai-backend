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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class ShiftPlan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      shiftDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['shiftDate'],
      ),
      startTimeMinutes: jsonSerialization['startTimeMinutes'] as int,
      shiftHours: jsonSerialization['shiftHours'] as int,
      breakIntervalMinutes: jsonSerialization['breakIntervalMinutes'] as int,
      breakDurationMinutes: jsonSerialization['breakDurationMinutes'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [ShiftPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
