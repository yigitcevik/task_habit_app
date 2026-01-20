import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/datasources/task_local_datasource.dart';
import '../../data/datasources/task_remote_datasource.dart';
import '../../data/repositories/task_repository.dart';

part 'task_providers.g.dart';

@riverpod
TaskLocalDataSource taskLocalDataSource(TaskLocalDataSourceRef ref) {
  return TaskLocalDataSourceImpl();
}

@riverpod
TaskRemoteDataSource taskRemoteDataSource(TaskRemoteDataSourceRef ref) {
  return TaskFakeRemoteDataSource();
}

@riverpod
TaskRepository taskRepository(TaskRepositoryRef ref) {
  final local = ref.watch(taskLocalDataSourceProvider);
  final remote = ref.watch(taskRemoteDataSourceProvider);

  return TaskRepositoryImpl(local, remote);
}
