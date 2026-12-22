import 'ownership_record.dart';
import 'vehicle.dart';

/// Persistence boundary for ownership use cases. Implementations own storage,
/// migrations and atomic writes; presentation never depends on SQLite.
abstract interface class OwnershipRepository {
  Future<List<EvVehicle>> vehicles();
  Future<int> addVehicle(EvVehicle vehicle);
  Future<void> updateVehicle(EvVehicle vehicle);
  Future<void> archiveVehicle(int id, bool archived);
  Future<void> deleteVehicle(int id);
  Future<List<OwnershipRecord>> records({int? vehicleId});
  Future<(List<EvVehicle>, List<OwnershipRecord>)> ownershipSnapshot();
  Future<List<OwnershipRecord>> recordsFor(int vehicleId);
  Future<int> addRecord(OwnershipRecord record);
  Future<void> addInstallments(OwnershipRecord first, int count);
  Future<void> updateRecord(OwnershipRecord record);
  Future<void> deleteRecord(int id, int vehicleId);
  Future<String> exportBackup();
  Future<void> restoreBackup(String contents);
  Future<String> exportCsv();
}
