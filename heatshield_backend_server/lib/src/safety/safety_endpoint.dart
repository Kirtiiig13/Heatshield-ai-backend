
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class SafetyEndpoint extends Endpoint {
  Future<SafetyCheckIn> createSafetyCheckIn(
    Session session, {
    required int workerId,
    required String symptoms,
    required int severity,
    required bool hasWaterAccess,
    required bool hasTakenRestBreak,
    String? notes,
  }) async {
    if (severity < 0 || severity > 5) {
      throw Exception('Severity must be between 0 and 5.');
    }

    if (symptoms.split(',').every((s) => s.trim().isEmpty)) {
      throw Exception('At least one symptom is required.');
    }

    final worker = await Worker.db.findById(session, workerId);

    if (worker == null) {
      throw Exception('Worker not found.');
    }

    final checkIn = SafetyCheckIn(
      workerId: workerId,
      workerName: worker.name,
      workerCode: worker.workerCode,
      symptoms: symptoms.trim(),
      severity: severity,
      hasWaterAccess: hasWaterAccess,
      hasTakenRestBreak: hasTakenRestBreak,
      notes: notes?.trim().isEmpty == true ? null : notes?.trim(),
      reportedAt: DateTime.now().toUtc(),
    );

    // Return the stored row so the client receives its id.
    return await SafetyCheckIn.db.insertRow(session, checkIn);
  }

  Future<List<SafetyCheckIn>> getSafetyCheckIns(
    Session session,
  ) async {
    return await SafetyCheckIn.db.find(
      session,
      orderBy: (t) => t.reportedAt.desc(),
    );
  }

  Future<bool> deleteSafetyCheckIn(
    Session session,
    int id,
  ) async {
    final checkIn = await SafetyCheckIn.db.findById(session, id);

    if (checkIn == null) {
      return false;
    }

    await SafetyCheckIn.db.deleteRow(session, checkIn);

    return true;
  }
}
