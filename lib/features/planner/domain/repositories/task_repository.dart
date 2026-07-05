import '../entities/task.dart';

abstract class TaskRepository {
  Future<List<Task>> getTasksForDate(DateTime date);
  Future<Task> getTaskById(String id);
  Future<Task> createTask(Task task);
  Future<Task> updateTask(Task task);
  Future<void> deleteTask(String id);
  Future<void> toggleTaskCompletion(String id);
}
