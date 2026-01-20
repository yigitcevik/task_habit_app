import 'dart:math';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/app_strings.dart';
import '../models/habit_model.dart';

abstract class HabitRemoteDataSource {
  Future<List<HabitModel>> fetchHabits();
}

class HabitFakeRemoteDataSource implements HabitRemoteDataSource {
  @override
  Future<List<HabitModel>> fetchHabits() async {
    // API gecikmesini simüle etmek için 2 saniye bekletiyoruz.
    await Future.delayed(const Duration(seconds: 2));

    // %10 ihtimalle rastgele sunucu hatası fırlatıyoruz.
    if (Random().nextDouble() < 0.1) {
      throw Exception(AppStrings.habitServerError);
    }

    final now = DateTime.now();

    return [
      HabitModel(
        id: const Uuid().v4(),
        title: "Remote: Her Gün Kod Yaz",
        createdAt: now.subtract(const Duration(days: 10)),
        streak: 10,
        targetDays: 365,
        lastCompletedDate: now.subtract(const Duration(days: 1)),
      ),
      HabitModel(
        id: const Uuid().v4(),
        title: "Remote: İngilizce Çalış",
        createdAt: now.subtract(const Duration(days: 3)),
        streak: 3,
        targetDays: 30,
        lastCompletedDate: now,
      ),
    ];
  }
}
