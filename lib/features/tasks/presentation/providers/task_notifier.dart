import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/task_model.dart';
import '../../data/repositories/task_repository.dart';

enum TaskStateStatus { initial, loading, success, error }

class TaskState {
  final List<TaskModel> tasks;
  final TaskStateStatus status;
  final String? errorMessage;

  TaskState({
    required this.tasks,
    this.status = TaskStateStatus.initial,
    this.errorMessage,
  });

  TaskState copyWith({
    List<TaskModel>? tasks,
    TaskStateStatus? status,
    String? errorMessage,
  }) {
    return TaskState(
      tasks: tasks ?? this.tasks,
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }
}

class TaskNotifier extends StateNotifier<TaskState> {
  final TaskRepository _repository;

  TaskNotifier(this._repository) : super(TaskState(tasks: [])) {
    loadTasks();
  }

  Future<void> loadTasks() async {
    final localTasks = _repository.getLocalTasks();
    state = state.copyWith(
      tasks: localTasks,
      status: TaskStateStatus.loading,
    );

    try {
      final syncedTasks = await _repository.syncRemoteTasks();
      state = state.copyWith(
        tasks: syncedTasks,
        status: TaskStateStatus.success,
        errorMessage: null,
      );
    } catch (e) {
      state = state.copyWith(
        status: TaskStateStatus.error,
        errorMessage: e.toString().replaceAll("Exception: ", ""),
      );
    }
  }

  Future<void> retry() async {
    loadTasks();
  }

  Future<void> addTask({
    required String title,
    String? description,
    required TaskPriority priority,
    DateTime? dueDate,
  }) async {
    final newTask = TaskModel(
      id: const Uuid().v4(),
      title: title,
      description: description,
      createdAt: DateTime.now(),
      priority: priority,
      dueDate: dueDate,
      isCompleted: false,
    );

    state = state.copyWith(tasks: [...state.tasks, newTask]);

    await _repository.addTask(newTask);
  }

  Future<void> updateTaskDetails(TaskModel updatedTask) async {
    final updatedList = [
      for (final t in state.tasks)
        if (t.id == updatedTask.id) updatedTask else t
    ];
    state = state.copyWith(tasks: updatedList);

    await _repository.updateTask(updatedTask);
  }

  Future<void> toggleTask(String id) async {
    final task = state.tasks.firstWhere((t) => t.id == id);
    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);

    final updatedList = [
      for (final t in state.tasks)
        if (t.id == id) updatedTask else t
    ];
    state = state.copyWith(tasks: updatedList);

    await _repository.updateTask(updatedTask);
  }

  Future<void> deleteTask(String id) async {
    final updatedList = state.tasks.where((t) => t.id != id).toList();
    state = state.copyWith(tasks: updatedList);

    await _repository.deleteTask(id);
  }
}

final taskNotifierProvider =
    StateNotifierProvider<TaskNotifier, TaskState>((ref) {
  final repository = ref.read(taskRepositoryProvider);
  return TaskNotifier(repository);
});
