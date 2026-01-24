import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasources/task_local_datasource.dart';
import '../datasources/task_remote_datasource.dart';
import '../models/task_model.dart';

abstract class TaskRepository {
  List<TaskModel> getLocalTasks();
  Future<List<TaskModel>> syncRemoteTasks();
  Future<void> addTask(TaskModel task);
  Future<void> updateTask(TaskModel task);
  Future<void> deleteTask(String id);
}

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource _localDataSource;
  final TaskRemoteDataSource _remoteDataSource;

  TaskRepositoryImpl(this._localDataSource, this._remoteDataSource);

  @override
  List<TaskModel> getLocalTasks() {
    return _localDataSource.getTasks();
  }

  @override
  Future<List<TaskModel>> syncRemoteTasks() async {
    final remoteTasks = await _remoteDataSource.fetchTasks();
    // 1. Sunucudan veriyi çek.
    // 2. Çakışmayı önlemek için local cache'i temizle.
    // 3. Yeni verileri locale yaz.
    await _localDataSource.clearAll();

    for (var task in remoteTasks) {
      await _localDataSource.addTask(task);
    }

    return _localDataSource.getTasks();
  }

  @override
  Future<void> addTask(TaskModel task) async {
    await _localDataSource.addTask(task);
    await _remoteDataSource.syncTask(task);
  }

  @override
  Future<void> updateTask(TaskModel task) async {
    await _localDataSource.updateTask(task);
    await _remoteDataSource.syncTask(task);
  }

  @override
  Future<void> deleteTask(String id) async {
    await _localDataSource.deleteTask(id);
    await _remoteDataSource.deleteTask(id);
  }
}

final taskLocalDataSourceProvider = Provider<TaskLocalDataSource>((ref) {
  return TaskLocalDataSourceImpl();
});

final taskRemoteDataSourceProvider = Provider<TaskRemoteDataSource>((ref) {
  return TaskFakeRemoteDataSource();
});

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final local = ref.watch(taskLocalDataSourceProvider);
  final remote = ref.watch(taskRemoteDataSourceProvider);
  return TaskRepositoryImpl(local, remote);
});
