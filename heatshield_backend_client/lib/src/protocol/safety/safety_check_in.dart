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

abstract class SafetyCheckIn
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      hasWaterAccess: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasWaterAccess'],
      ),
      hasTakenRestBreak: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasTakenRestBreak'],
      ),
      notes: jsonSerialization['notes'] as String?,
      reportedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['reportedAt'],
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

  String symptoms;

  int severity;

  bool hasWaterAccess;

  bool hasTakenRestBreak;

  String? notes;

  DateTime reportedAt;

  /// Returns a shallow copy of this [SafetyCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
