import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import '../../domain/entities/medication.dart';
import '../../domain/repositories/medication_repository.dart';
import '../../data/repositories/isar_medication_repository.dart';
import '../../../../core/services/database_service.dart';
import '../../../../core/services/notification_service.dart';

final isarProvider = FutureProvider<Isar>((ref) async {
  final db = DatabaseService();
  await db.initialize();
  return await db.isar;
});

final medicationRepositoryProvider = Provider<MedicationRepository>((ref) {
  return IsarMedicationRepository(ref.watch(isarProvider).value!);
});

final todaysMedicationsProvider = FutureProvider<List<Medication>>((ref) {
  final repository = ref.watch(medicationRepositoryProvider);
  return repository.getTodaysMedications();
});

final allMedicationsProvider = FutureProvider<List<Medication>>((ref) {
  final repository = ref.watch(medicationRepositoryProvider);
  return repository.getAllMedications();
});

class MedicationNotifier extends StateNotifier<AsyncValue<void>> {
  final MedicationRepository repository;
  final NotificationService notificationService;

  MedicationNotifier(this.repository, this.notificationService) : super(const AsyncValue.data(null));

  Future<void> addMedication(Medication medication) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repository.createMedication(medication));
  }

  Future<void> updateMedication(Medication medication) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repository.updateMedication(medication));
  }

  Future<void> deleteMedication(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repository.deleteMedication(id));
  }

  Future<void> markAsTaken(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repository.markAsTaken(id));
  }
}

final medicationNotifierProvider = StateNotifierProvider<MedicationNotifier, AsyncValue<void>>((ref) {
  final repository = ref.watch(medicationRepositoryProvider);
  final notificationService = NotificationService();
  return MedicationNotifier(repository, notificationService);
});
