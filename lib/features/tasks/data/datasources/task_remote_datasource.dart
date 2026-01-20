import 'dart:math';
import '../../../../core/constants/app_strings.dart';
import '../models/task_model.dart';

abstract class TaskRemoteDataSource {
  Future<List<TaskModel>> fetchTasks();
  Future<void> syncTask(TaskModel task);
}

class TaskFakeRemoteDataSource implements TaskRemoteDataSource {
  @override
  Future<List<TaskModel>> fetchTasks() async {
    // API gecikmesini simüle etmek için 2 saniye bekletiyoruz.
    await Future.delayed(const Duration(seconds: 2));

    // %10 ihtimalle rastgele sunucu hatası fırlatıyoruz.
    if (Random().nextDouble() < 0.1) {
      throw Exception(AppStrings.taskServerError);
    }

    final now = DateTime.now();

    return [
      TaskModel(
        id: 'remote_1',
        title: 'Backend Entegrasyonu (Server)',
        description: 'Bu görev Fake API tarafından gönderildi.',
        createdAt: now.subtract(const Duration(days: 1)),
        isCompleted: false,
        priority: TaskPriority.high,
        dueDate: now.add(const Duration(days: 5)),
      ),
      TaskModel(
        id: 'remote_2',
        title: 'Eski Logları Temizle',
        description: 'Sunucu üzerindeki gereksiz log dosyaları silindi.',
        createdAt: now.subtract(const Duration(days: 10)),
        isCompleted: true,
        priority: TaskPriority.low,
        dueDate: now.subtract(const Duration(days: 2)),
      ),
    ];
  }

  @override
  Future<void> syncTask(TaskModel task) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
