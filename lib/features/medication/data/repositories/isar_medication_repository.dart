import 'package:isar/isar.dart';
import '../../domain/entities/medication.dart';
import '../../domain/repositories/medication_repository.dart';

class IsarMedicationRepository implements MedicationRepository {
  final Isar isar;

  IsarMedicationRepository(this.isar);

  @override
  Future<List<Medication>> getAllMedications() async {
    return isar.medications.where().findAll();
  }

  @override
  Future<Medication?> getMedicationById(String id) async {
    final meds = await isar.medications.filter().idEqualTo(id).findFirst();
    return meds;
  }

  @override
  Future<Medication> createMedication(Medication medication) async {
    final isarMedication = medication.copyWith();
    await isar.writeTxn(() => isar.medications.put(isarMedication));
    return isarMedication;
  }

  @override
  Future<Medication> updateMedication(Medication medication) async {
    await isar.writeTxn(() => isar.medications.put(medication));
    return medication;
  }

  @override
  Future<void> deleteMedication(String id) async {
    await isar.writeTxn(() => isar.medications.filter().idEqualTo(id).deleteFirst());
  }

  @override
  Future<void> markAsTaken(String id) async {
    final med = await getMedicationById(id);
    if (med != null) {
      await updateMedication(med.copyWith(isTakenToday: true));
    }
  }

  @override
  Future<void> resetDailyStatus() async {
    final meds = await getAllMedications();
    for (final med in meds) {
      if (med.repeatDaily && med.isTakenToday) {
        await updateMedication(med.copyWith(isTakenToday: false));
      }
    }
  }

  @override
  Future<List<Medication>> getTodaysMedications() async {
    final all = await getAllMedications();
    return all.where((med) => !med.isTakenToday).toList();
  }
}
