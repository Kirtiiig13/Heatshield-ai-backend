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

abstract class Worker
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      isAcclimatized: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isAcclimatized'],
      ),
      hasShadeAccess: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasShadeAccess'],
      ),
      hasWaterAccess: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasWaterAccess'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Worker]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
