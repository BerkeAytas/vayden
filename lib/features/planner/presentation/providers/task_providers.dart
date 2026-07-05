import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/riverpod.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../../data/repositories/mock_task_repository.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return MockTaskRepository();
});

final selectedDateProvider = StateProvider<DateTime>((ref) {
  return DateTime.now();
});

final tasksForDateProvider = FutureProvider<List<Task>>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  final selectedDate = ref.watch(selectedDateProvider);
  return repository.getTasksForDate(selectedDate);
});

class TaskNotifier extends StateNotifier<AsyncValue<void>> {
  final TaskRepository repository;

  TaskNotifier(this.repository) : super(const AsyncValue.data(null));

  Future<void> addTask(Task task) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repository.createTask(task));
  }

  Future<void> updateTask(Task task) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repository.updateTask(task));
  }

  Future<void> deleteTask(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repository.deleteTask(id));
  }

  Future<void> toggleTask(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => repository.toggleTaskCompletion(id));
  }
}

final taskNotifierProvider = StateNotifierProvider<TaskNotifier, AsyncValue<void>>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return TaskNotifier(repository);
});
