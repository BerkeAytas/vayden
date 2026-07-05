import 'package:isar/isar.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';

class IsarTaskRepository implements TaskRepository {
  final Isar isar;

  IsarTaskRepository(this.isar);

  @override
  Future<List<Task>> getTasksForDate(DateTime date) async {
    final all = await isar.tasks.where().findAll();
    return all.where((task) => _isSameDay(task.date, date)).toList();
  }

  @override
  Future<Task> getTaskById(String id) async {
    final task = await isar.tasks.filter().idEqualTo(id).findFirst();
    if (task == null) throw Exception('Task not found');
    return task;
  }

  @override
  Future<Task> createTask(Task task) async {
    final isarTask = task.copyWith();
    await isar.writeTxn(() => isar.tasks.put(isarTask));
    return isarTask;
  }

  @override
  Future<Task> updateTask(Task task) async {
    await isar.writeTxn(() => isar.tasks.put(task));
    return task;
  }

  @override
  Future<void> deleteTask(String id) async {
    await isar.writeTxn(() => isar.tasks.filter().idEqualTo(id).deleteFirst());
  }

  @override
  Future<void> toggleTaskCompletion(String id) async {
    final task = await getTaskById(id);
    await updateTask(task.copyWith(isCompleted: !task.isCompleted));
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
