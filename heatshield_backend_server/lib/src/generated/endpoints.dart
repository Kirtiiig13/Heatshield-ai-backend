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
import 'package:serverpod/serverpod.dart' as _is;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../safety/safety_endpoint.dart' as _imnkjuqx;
import '../shifts/shift_endpoint.dart' as _ijhkwxre;
import '../workers/worker_endpoint.dart' as _ihkrrmcf;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'safety': _imnkjuqx.SafetyEndpoint()
        ..initialize(
          server,
          'safety',
          null,
        ),
      'shift': _ijhkwxre.ShiftEndpoint()
        ..initialize(
          server,
          'shift',
          null,
        ),
      'worker': _ihkrrmcf.WorkerEndpoint()
        ..initialize(
          server,
          'worker',
          null,
        ),
    };
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['safety'] = _is.EndpointConnector(
      name: 'safety',
      endpoint: endpoints['safety']!,
      methodConnectors: {
        'createSafetyCheckIn': _is.MethodConnector(
          name: 'createSafetyCheckIn',
          params: {
            'workerId': _is.ParameterDescription(
              name: 'workerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'symptoms': _is.ParameterDescription(
              name: 'symptoms',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'severity': _is.ParameterDescription(
              name: 'severity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'hasWaterAccess': _is.ParameterDescription(
              name: 'hasWaterAccess',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'hasTakenRestBreak': _is.ParameterDescription(
              name: 'hasTakenRestBreak',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['safety'] as _imnkjuqx.SafetyEndpoint)
                  .createSafetyCheckIn(
                    session,
                    workerId: params['workerId'],
                    symptoms: params['symptoms'],
                    severity: params['severity'],
                    hasWaterAccess: params['hasWaterAccess'],
                    hasTakenRestBreak: params['hasTakenRestBreak'],
                    notes: params['notes'],
                  ),
        ),
        'getSafetyCheckIns': _is.MethodConnector(
          name: 'getSafetyCheckIns',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['safety'] as _imnkjuqx.SafetyEndpoint)
                  .getSafetyCheckIns(session),
        ),
        'deleteSafetyCheckIn': _is.MethodConnector(
          name: 'deleteSafetyCheckIn',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['safety'] as _imnkjuqx.SafetyEndpoint)
                  .deleteSafetyCheckIn(
                    session,
                    params['id'],
                  ),
        ),
      },
    );
    connectors['shift'] = _is.EndpointConnector(
      name: 'shift',
      endpoint: endpoints['shift']!,
      methodConnectors: {
        'createShiftPlan': _is.MethodConnector(
          name: 'createShiftPlan',
          params: {
            'workerId': _is.ParameterDescription(
              name: 'workerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'shiftDate': _is.ParameterDescription(
              name: 'shiftDate',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'startTimeMinutes': _is.ParameterDescription(
              name: 'startTimeMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'shiftHours': _is.ParameterDescription(
              name: 'shiftHours',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'breakIntervalMinutes': _is.ParameterDescription(
              name: 'breakIntervalMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'breakDurationMinutes': _is.ParameterDescription(
              name: 'breakDurationMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shift'] as _ijhkwxre.ShiftEndpoint)
                  .createShiftPlan(
                    session,
                    workerId: params['workerId'],
                    shiftDate: params['shiftDate'],
                    startTimeMinutes: params['startTimeMinutes'],
                    shiftHours: params['shiftHours'],
                    breakIntervalMinutes: params['breakIntervalMinutes'],
                    breakDurationMinutes: params['breakDurationMinutes'],
                  ),
        ),
        'getShiftPlans': _is.MethodConnector(
          name: 'getShiftPlans',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shift'] as _ijhkwxre.ShiftEndpoint)
                  .getShiftPlans(session),
        ),
        'getWorkerShiftPlans': _is.MethodConnector(
          name: 'getWorkerShiftPlans',
          params: {
            'workerId': _is.ParameterDescription(
              name: 'workerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shift'] as _ijhkwxre.ShiftEndpoint)
                  .getWorkerShiftPlans(
                    session,
                    params['workerId'],
                  ),
        ),
        'deleteShiftPlan': _is.MethodConnector(
          name: 'deleteShiftPlan',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shift'] as _ijhkwxre.ShiftEndpoint)
                  .deleteShiftPlan(
                    session,
                    params['id'],
                  ),
        ),
      },
    );
    connectors['worker'] = _is.EndpointConnector(
      name: 'worker',
      endpoint: endpoints['worker']!,
      methodConnectors: {
        'createWorker': _is.MethodConnector(
          name: 'createWorker',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'workerCode': _is.ParameterDescription(
              name: 'workerCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'jobRole': _is.ParameterDescription(
              name: 'jobRole',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'workload': _is.ParameterDescription(
              name: 'workload',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'shiftDurationHours': _is.ParameterDescription(
              name: 'shiftDurationHours',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'clothingPpe': _is.ParameterDescription(
              name: 'clothingPpe',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isAcclimatized': _is.ParameterDescription(
              name: 'isAcclimatized',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'hasShadeAccess': _is.ParameterDescription(
              name: 'hasShadeAccess',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'hasWaterAccess': _is.ParameterDescription(
              name: 'hasWaterAccess',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['worker'] as _ihkrrmcf.WorkerEndpoint)
                  .createWorker(
                    session,
                    name: params['name'],
                    workerCode: params['workerCode'],
                    jobRole: params['jobRole'],
                    workload: params['workload'],
                    shiftDurationHours: params['shiftDurationHours'],
                    clothingPpe: params['clothingPpe'],
                    isAcclimatized: params['isAcclimatized'],
                    hasShadeAccess: params['hasShadeAccess'],
                    hasWaterAccess: params['hasWaterAccess'],
                  ),
        ),
        'getWorkers': _is.MethodConnector(
          name: 'getWorkers',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['worker'] as _ihkrrmcf.WorkerEndpoint)
                  .getWorkers(session),
        ),
        'updateWorker': _is.MethodConnector(
          name: 'updateWorker',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'workerCode': _is.ParameterDescription(
              name: 'workerCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'jobRole': _is.ParameterDescription(
              name: 'jobRole',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'workload': _is.ParameterDescription(
              name: 'workload',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'shiftDurationHours': _is.ParameterDescription(
              name: 'shiftDurationHours',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'clothingPpe': _is.ParameterDescription(
              name: 'clothingPpe',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isAcclimatized': _is.ParameterDescription(
              name: 'isAcclimatized',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'hasShadeAccess': _is.ParameterDescription(
              name: 'hasShadeAccess',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'hasWaterAccess': _is.ParameterDescription(
              name: 'hasWaterAccess',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['worker'] as _ihkrrmcf.WorkerEndpoint)
                  .updateWorker(
                    session,
                    id: params['id'],
                    name: params['name'],
                    workerCode: params['workerCode'],
                    jobRole: params['jobRole'],
                    workload: params['workload'],
                    shiftDurationHours: params['shiftDurationHours'],
                    clothingPpe: params['clothingPpe'],
                    isAcclimatized: params['isAcclimatized'],
                    hasShadeAccess: params['hasShadeAccess'],
                    hasWaterAccess: params['hasWaterAccess'],
                  ),
        ),
        'deleteWorker': _is.MethodConnector(
          name: 'deleteWorker',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['worker'] as _ihkrrmcf.WorkerEndpoint)
                  .deleteWorker(
                    session,
                    params['id'],
                  ),
        ),
      },
    );
  }
}
