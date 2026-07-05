import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../../features/medication/domain/entities/medication.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  Isar? _isar;

  Future<Isar> get isar async {
    if (_isar != null && _isar!.isOpen) {
      return _isar!;
    }
    throw StateError('DatabaseService has not been initialized. Call initialize() first.');
  }

  Future<void> initialize() async {
    if (_isar != null && _isar!.isOpen) return;

    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [MedicationSchema],
      directory: dir.path,
      inspector: true,
    );
  }

  Future<void> close() async {
    await _isar?.close();
    _isar = null;
  }
}
