
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class ShiftEndpoint extends Endpoint {
  // CREATE: Save a generated shift plan.
  Future<ShiftPlan> createShiftPlan(
    Session session, {
    required int workerId,
    required DateTime shiftDate,
    required int startTimeMinutes,
    required int shiftHours,
    required int breakIntervalMinutes,
    required int breakDurationMinutes,
  }) async {
    if (startTimeMinutes < 0 || startTimeMinutes >= 1440) {
      throw Exception('Invalid shift start time.');
    }

    if (shiftHours < 1 || shiftHours > 24) {
      throw Exception('Shift duration must be between 1 and 24 hours.');
    }

    if (breakIntervalMinutes < 1 || breakIntervalMinutes > 1440) {
      throw Exception('Invalid break interval.');
    }

    if (breakDurationMinutes < 1 ||
        breakDurationMinutes >= breakIntervalMinutes) {
      throw Exception(
        'Break duration must be positive and shorter than the break interval.',
      );
    }

    final worker = await Worker.db.findById(session, workerId);

    if (worker == null) {
      throw Exception('Worker not found.');
    }

    final plan = ShiftPlan(
      workerId: worker.id!,
      workerName: worker.name,
      workerCode: worker.workerCode,
      shiftDate: DateTime.utc(
        shiftDate.year,
        shiftDate.month,
        shiftDate.day,
      ),
      startTimeMinutes: startTimeMinutes,
      shiftHours: shiftHours,
      breakIntervalMinutes: breakIntervalMinutes,
      breakDurationMinutes: breakDurationMinutes,
      createdAt: DateTime.now().toUtc(),
    );

    return await ShiftPlan.db.insertRow(session, plan);
  }

  // READ: Get all saved shift plans.
  Future<List<ShiftPlan>> getShiftPlans(Session session) async {
    return await ShiftPlan.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  // READ: Get saved plans for a particular worker.
  Future<List<ShiftPlan>> getWorkerShiftPlans(
    Session session,
    int workerId,
  ) async {
    return await ShiftPlan.db.find(
      session,
      where: (t) => t.workerId.equals(workerId),
    );
  }

  // DELETE: Delete a saved shift plan.
  Future<bool> deleteShiftPlan(
    Session session,
    int id,
  ) async {
    final plan = await ShiftPlan.db.findById(session, id);

    if (plan == null) {
      return false;
    }

    await ShiftPlan.db.deleteRow(session, plan);
    return true;
  }
}
