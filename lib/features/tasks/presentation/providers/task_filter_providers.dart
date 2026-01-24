import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/task_model.dart';
import 'task_notifier.dart';

enum TaskFilterStatus { all, active, completed }

final searchQueryProvider = StateProvider<String>((ref) => '');

final filterStatusProvider =
    StateProvider<TaskFilterStatus>((ref) => TaskFilterStatus.all);

final filteredTaskListProvider = Provider<List<TaskModel>>((ref) {
  final taskState = ref.watch(taskNotifierProvider);

  final allTasks = taskState.tasks;

  final filterStatus = ref.watch(filterStatusProvider);
  final searchQuery = ref.watch(searchQueryProvider).toLowerCase();

  List<TaskModel> tempTasks = allTasks;

  if (filterStatus == TaskFilterStatus.active) {
    tempTasks = tempTasks.where((task) => !task.isCompleted).toList();
  } else if (filterStatus == TaskFilterStatus.completed) {
    tempTasks = tempTasks.where((task) => task.isCompleted).toList();
  }

  if (searchQuery.isNotEmpty) {
    tempTasks = tempTasks.where((task) {
      return task.title.toLowerCase().contains(searchQuery);
    }).toList();
  }

  tempTasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));

  return tempTasks;
});
