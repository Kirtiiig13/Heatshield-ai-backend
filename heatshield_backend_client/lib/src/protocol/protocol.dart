/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:heatshield_backend_client/src/protocol/safety/safety_check_in.dart'
    as _i4yaayjl;
import 'package:heatshield_backend_client/src/protocol/shifts/shift_plan.dart'
    as _itxwnf82;
import 'package:heatshield_backend_client/src/protocol/workers/worker.dart'
    as _inkr7hff;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'safety/safety_check_in.dart' as _i1c8jnz1;
import 'shifts/shift_plan.dart' as _i68zywx7;
import 'workers/worker.dart' as _i4hznpk3;
export 'greetings/greeting.dart';
export 'safety/safety_check_in.dart';
export 'shifts/shift_plan.dart';
export 'workers/worker.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i1c8jnz1.SafetyCheckIn>,
          _isc.getType<_i68zywx7.ShiftPlan>,
          _isc.getType<_i4hznpk3.Worker>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_i1c8jnz1.SafetyCheckIn?>,
          _isc.getType<_i68zywx7.ShiftPlan?>,
          _isc.getType<_i4hznpk3.Worker?>,
          _isc.getType<List<_i4yaayjl.SafetyCheckIn>>,
          _isc.getType<List<_itxwnf82.ShiftPlan>>,
          _isc.getType<List<_inkr7hff.Worker>>,
        ],
        modules: const [],
        classNames: const [
          'Greeting',
          'SafetyCheckIn',
          'ShiftPlan',
          'Worker',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i1c8jnz1.SafetyCheckIn) {
      return _i1c8jnz1.SafetyCheckIn.fromJson(data) as T;
    }
    if (t == _i68zywx7.ShiftPlan) {
      return _i68zywx7.ShiftPlan.fromJson(data) as T;
    }
    if (t == _i4hznpk3.Worker) {
      return _i4hznpk3.Worker.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1c8jnz1.SafetyCheckIn?>()) {
      return (data != null ? _i1c8jnz1.SafetyCheckIn.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i68zywx7.ShiftPlan?>()) {
      return (data != null ? _i68zywx7.ShiftPlan.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4hznpk3.Worker?>()) {
      return (data != null ? _i4hznpk3.Worker.fromJson(data) : null) as T;
    }
    if (t == List<_i4yaayjl.SafetyCheckIn>) {
      return (data as List)
              .map((e) => deserialize<_i4yaayjl.SafetyCheckIn>(e))
              .toList()
          as T;
    }
    if (t == List<_itxwnf82.ShiftPlan>) {
      return (data as List)
              .map((e) => deserialize<_itxwnf82.ShiftPlan>(e))
              .toList()
          as T;
    }
    if (t == List<_inkr7hff.Worker>) {
      return (data as List)
              .map((e) => deserialize<_inkr7hff.Worker>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _i1c8jnz1.SafetyCheckIn => 'SafetyCheckIn',
      _i68zywx7.ShiftPlan => 'ShiftPlan',
      _i4hznpk3.Worker => 'Worker',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'heatshield_backend.',
        '',
      );
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i1c8jnz1.SafetyCheckIn():
        return 'SafetyCheckIn';
      case _i68zywx7.ShiftPlan():
        return 'ShiftPlan';
      case _i4hznpk3.Worker():
        return 'Worker';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'SafetyCheckIn') {
      return deserialize<_i1c8jnz1.SafetyCheckIn>(data['data']);
    }
    if (dataClassName == 'ShiftPlan') {
      return deserialize<_i68zywx7.ShiftPlan>(data['data']);
    }
    if (dataClassName == 'Worker') {
      return deserialize<_i4hznpk3.Worker>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'heatshield_backend';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
