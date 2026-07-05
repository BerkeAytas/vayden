import '../entities/medication.dart';

abstract class MedicationRepository {
  Future<List<Medication>> getAllMedications();
  Future<Medication?> getMedicationById(String id);
  Future<Medication> createMedication(Medication medication);
  Future<Medication> updateMedication(Medication medication);
  Future<void> deleteMedication(String id);
  Future<void> markAsTaken(String id);
  Future<void> resetDailyStatus();
  Future<List<Medication>> getTodaysMedications();
}
