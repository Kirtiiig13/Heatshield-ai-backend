
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class WorkerEndpoint extends Endpoint {
  // CREATE: Add a new worker.
  Future<Worker> createWorker(
    Session session, {
    required String name,
    required String workerCode,
    required String jobRole,
    required String workload,
    required int shiftDurationHours,
    required String clothingPpe,
    required bool isAcclimatized,
    required bool hasShadeAccess,
    required bool hasWaterAccess,
  }) async {
    final cleanName = name.trim();
    final cleanCode = workerCode.trim().toUpperCase();

    if (cleanName.isEmpty || cleanCode.isEmpty) {
      throw Exception('Worker name and worker code are required.');
    }

    if (shiftDurationHours < 1 || shiftDurationHours > 24) {
      throw Exception('Shift duration must be between 1 and 24 hours.');
    }

    final existingWorker = await Worker.db.findFirstRow(
      session,
      where: (t) => t.workerCode.equals(cleanCode),
    );

    if (existingWorker != null) {
      throw Exception('A worker with this code already exists.');
    }

    final worker = Worker(
      name: cleanName,
      workerCode: cleanCode,
      jobRole: jobRole.trim(),
      workload: workload.trim(),
      shiftDurationHours: shiftDurationHours,
      clothingPpe: clothingPpe.trim(),
      isAcclimatized: isAcclimatized,
      hasShadeAccess: hasShadeAccess,
      hasWaterAccess: hasWaterAccess,
      createdAt: DateTime.now().toUtc(),
    );

    return await Worker.db.insertRow(session, worker);
  }

  // READ: Get all workers.
  Future<List<Worker>> getWorkers(Session session) async {
    return await Worker.db.find(
      session,
      orderBy: (t) => t.name,
    );
  }

  // UPDATE: Edit an existing worker.
  Future<Worker> updateWorker(
    Session session, {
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
  }) async {
    final cleanName = name.trim();
    final cleanCode = workerCode.trim().toUpperCase();

    if (cleanName.isEmpty || cleanCode.isEmpty) {
      throw Exception('Worker name and worker code are required.');
    }

    if (shiftDurationHours < 1 || shiftDurationHours > 24) {
      throw Exception('Shift duration must be between 1 and 24 hours.');
    }

    final existingWorker = await Worker.db.findById(session, id);

    if (existingWorker == null) {
      throw Exception('Worker not found.');
    }

    final duplicateCode = await Worker.db.findFirstRow(
      session,
      where: (t) => t.workerCode.equals(cleanCode),
    );

    if (duplicateCode != null && duplicateCode.id != id) {
      throw Exception('Another worker already uses this code.');
    }

    final updatedWorker = existingWorker.copyWith(
      name: cleanName,
      workerCode: cleanCode,
      jobRole: jobRole.trim(),
      workload: workload.trim(),
      shiftDurationHours: shiftDurationHours,
      clothingPpe: clothingPpe.trim(),
      isAcclimatized: isAcclimatized,
      hasShadeAccess: hasShadeAccess,
      hasWaterAccess: hasWaterAccess,
    );

    return await Worker.db.updateRow(session, updatedWorker);
  }

  // DELETE: Remove a worker.
  Future<bool> deleteWorker(
    Session session,
    int id,
  ) async {
    final worker = await Worker.db.findById(session, id);

    if (worker == null) {
      return false;
    }

    await Worker.db.deleteRow(session, worker);
    return true;
  }
}
