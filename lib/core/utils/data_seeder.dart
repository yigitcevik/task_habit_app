import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../constants/app_constants.dart';
import '../../features/tasks/data/models/task_model.dart';
import '../../features/habits/data/models/habit_model.dart';

class DataSeeder {
  static Future<void> seed() async {
    print("SEEDING BAŞLADI...");

    final taskBox = Hive.box<TaskModel>(AppConstants.taskBoxName);
    final habitBox = Hive.box<HabitModel>(AppConstants.habitBoxName);
    final now = DateTime.now();

    if (taskBox.length < 3) {
      print("Task: Local veriler basılıyor...");
      await taskBox.clear();

      final tasks = [
        TaskModel(
          id: const Uuid().v4(),
          title: "Mülakat Projesini Teslim Et",
          description:
              "Clean Architecture yapısını kontrol et ve son testleri yap.",
          createdAt: now.subtract(const Duration(days: 1)),
          priority: TaskPriority.high,
          dueDate: now.add(const Duration(days: 1)),
          isCompleted: false,
        ),
        TaskModel(
          id: const Uuid().v4(),
          title: "Market Alışverişi",
          description: "Süt, yumurta, kahve ve deterjan alınacak.",
          createdAt: now,
          priority: TaskPriority.medium,
          dueDate: now,
          isCompleted: false,
        ),
        TaskModel(
          id: const Uuid().v4(),
          title: "Fatura Ödemeleri",
          description: "Elektrik ve Su faturası son ödeme tarihi yaklaşıyor.",
          createdAt: now.subtract(const Duration(days: 2)),
          priority: TaskPriority.low,
          dueDate: now.add(const Duration(days: 3)),
          isCompleted: false,
        ),
        TaskModel(
          id: const Uuid().v4(),
          title: "Flutter Kurulumu",
          description: "Yeni bilgisayara Flutter SDK kuruldu.",
          createdAt: now.subtract(const Duration(days: 5)),
          priority: TaskPriority.high,
          dueDate: now.subtract(const Duration(days: 1)),
          isCompleted: true,
        ),
      ];

      for (var task in tasks) {
        await taskBox.put(task.id, task);
      }
      print("Tasklar başarıyla eklendi!");
    }

    if (habitBox.length < 3) {
      print("Habit: Local veriler basılıyor...");
      await habitBox.clear();

      final habits = [
        HabitModel(
          id: const Uuid().v4(),
          title: "Günde 2 Litre Su İç",
          createdAt: now.subtract(const Duration(days: 10)),
          streak: 5,
          targetDays: 21,
          lastCompletedDate: now.subtract(const Duration(days: 1)),
        ),
        HabitModel(
          id: const Uuid().v4(),
          title: "30 Dakika Kitap Oku",
          createdAt: now.subtract(const Duration(days: 5)),
          streak: 2,
          targetDays: 30,
          lastCompletedDate: now,
        ),
      ];

      for (var habit in habits) {
        await habitBox.put(habit.id, habit);
      }
      print("Alışkanlıklar başarıyla eklendi!");
    }

    print("SEEDING BİTTİ.");
  }
}
