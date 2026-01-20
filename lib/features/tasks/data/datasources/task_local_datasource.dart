import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/data/base_local_datasource.dart';
import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  List<TaskModel> getTasks();
  Future<void> addTask(TaskModel task);
  Future<void> updateTask(TaskModel task);
  Future<void> deleteTask(String id);
  Future<void> clearAll();
}

class TaskLocalDataSourceImpl extends BaseLocalDataSource<TaskModel>
    implements TaskLocalDataSource {
  TaskLocalDataSourceImpl()
      : super(Hive.box<TaskModel>(AppConstants.taskBoxName));

  @override
  List<TaskModel> getTasks() => getAll();

  @override
  Future<void> addTask(TaskModel task) => save(task.id, task);

  @override
  Future<void> updateTask(TaskModel task) => save(task.id, task);

  @override
  Future<void> deleteTask(String id) => delete(id);
}
