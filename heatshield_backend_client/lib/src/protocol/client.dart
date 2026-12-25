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
import 'package:heatshield_backend_client/src/protocol/greetings/greeting.dart'
    as _idromoby;
import 'package:heatshield_backend_client/src/protocol/safety/safety_check_in.dart'
    as _i4yaayjl;
import 'package:heatshield_backend_client/src/protocol/shifts/shift_plan.dart'
    as _itxwnf82;
import 'package:heatshield_backend_client/src/protocol/workers/worker.dart'
    as _inkr7hff;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_idromoby.Greeting> hello(String name) =>
      caller.callServerEndpoint<_idromoby.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// {@category Endpoint}
class EndpointSafety extends _isc.EndpointRef {
  EndpointSafety(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'safety';

  _ida.Future<_i4yaayjl.SafetyCheckIn> createSafetyCheckIn({
    required int workerId,
    required String symptoms,
    required int severity,
    required bool hasWaterAccess,
    required bool hasTakenRestBreak,
    String? notes,
  }) => caller.callServerEndpoint<_i4yaayjl.SafetyCheckIn>(
    'safety',
    'createSafetyCheckIn',
    {
      'workerId': workerId,
      'symptoms': symptoms,
      'severity': severity,
      'hasWaterAccess': hasWaterAccess,
      'hasTakenRestBreak': hasTakenRestBreak,
      'notes': notes,
    },
  );

  _ida.Future<List<_i4yaayjl.SafetyCheckIn>> getSafetyCheckIns() =>
      caller.callServerEndpoint<List<_i4yaayjl.SafetyCheckIn>>(
        'safety',
        'getSafetyCheckIns',
        {},
      );

  _ida.Future<bool> deleteSafetyCheckIn(int id) =>
      caller.callServerEndpoint<bool>(
        'safety',
        'deleteSafetyCheckIn',
        {'id': id},
      );
}

/// {@category Endpoint}
class EndpointShift extends _isc.EndpointRef {
  EndpointShift(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'shift';

  _ida.Future<_itxwnf82.ShiftPlan> createShiftPlan({
    required int workerId,
    required DateTime shiftDate,
    required int startTimeMinutes,
    required int shiftHours,
    required int breakIntervalMinutes,
    required int breakDurationMinutes,
  }) => caller.callServerEndpoint<_itxwnf82.ShiftPlan>(
    'shift',
    'createShiftPlan',
    {
      'workerId': workerId,
      'shiftDate': shiftDate,
      'startTimeMinutes': startTimeMinutes,
      'shiftHours': shiftHours,
      'breakIntervalMinutes': breakIntervalMinutes,
      'breakDurationMinutes': breakDurationMinutes,
    },
  );

  _ida.Future<List<_itxwnf82.ShiftPlan>> getShiftPlans() =>
      caller.callServerEndpoint<List<_itxwnf82.ShiftPlan>>(
        'shift',
        'getShiftPlans',
        {},
      );

  _ida.Future<List<_itxwnf82.ShiftPlan>> getWorkerShiftPlans(int workerId) =>
      caller.callServerEndpoint<List<_itxwnf82.ShiftPlan>>(
        'shift',
        'getWorkerShiftPlans',
        {'workerId': workerId},
      );

  _ida.Future<bool> deleteShiftPlan(int id) => caller.callServerEndpoint<bool>(
    'shift',
    'deleteShiftPlan',
    {'id': id},
  );
}

/// {@category Endpoint}
class EndpointWorker extends _isc.EndpointRef {
  EndpointWorker(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'worker';

  _ida.Future<_inkr7hff.Worker> createWorker({
    required String name,
    required String workerCode,
    required String jobRole,
    required String workload,
    required int shiftDurationHours,
    required String clothingPpe,
    required bool isAcclimatized,
    required bool hasShadeAccess,
    required bool hasWaterAccess,
  }) => caller.callServerEndpoint<_inkr7hff.Worker>(
    'worker',
    'createWorker',
    {
      'name': name,
      'workerCode': workerCode,
      'jobRole': jobRole,
      'workload': workload,
      'shiftDurationHours': shiftDurationHours,
      'clothingPpe': clothingPpe,
      'isAcclimatized': isAcclimatized,
      'hasShadeAccess': hasShadeAccess,
      'hasWaterAccess': hasWaterAccess,
    },
  );

  _ida.Future<List<_inkr7hff.Worker>> getWorkers() =>
      caller.callServerEndpoint<List<_inkr7hff.Worker>>(
        'worker',
        'getWorkers',
        {},
      );

  _ida.Future<_inkr7hff.Worker> updateWorker({
    required int id,
    required String name,
    required String workerCode,
    required String jobRole,
    required String workload,
    required int shiftDurationHours,
    required String clothingPpe,
    required bool isAcclimatized,
    required bool hasShadeAccess,
    required bool hasWaterAccess,
  }) => caller.callServerEndpoint<_inkr7hff.Worker>(
    'worker',
    'updateWorker',
    {
      'id': id,
      'name': name,
      'workerCode': workerCode,
      'jobRole': jobRole,
      'workload': workload,
      'shiftDurationHours': shiftDurationHours,
      'clothingPpe': clothingPpe,
      'isAcclimatized': isAcclimatized,
      'hasShadeAccess': hasShadeAccess,
      'hasWaterAccess': hasWaterAccess,
    },
  );

  _ida.Future<bool> deleteWorker(int id) => caller.callServerEndpoint<bool>(
    'worker',
    'deleteWorker',
    {'id': id},
  );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointSafety safety = EndpointSafety(this);

  late final EndpointShift shift = EndpointShift(this);

  late final EndpointWorker worker = EndpointWorker(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'greeting': greeting,
    'safety': safety,
    'shift': shift,
    'worker': worker,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
