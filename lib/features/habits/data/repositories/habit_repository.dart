import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/habit_model.dart';
import '../datasources/habit_local_datasource.dart';
import '../datasources/habit_remote_datasource.dart';

abstract class HabitRepository {
  List<HabitModel> getLocalHabits();
  Future<List<HabitModel>> syncRemoteHabits();
  Future<void> addHabit(HabitModel habit);
  Future<void> updateHabit(HabitModel habit);
  Future<void> deleteHabit(String id);
}

class HabitRepositoryImpl implements HabitRepository {
  final HabitLocalDataSource _localDataSource;
  final HabitRemoteDataSource _remoteDataSource;

  HabitRepositoryImpl(this._localDataSource, this._remoteDataSource);

  @override
  List<HabitModel> getLocalHabits() {
    return _localDataSource.getHabits();
  }

  @override
  Future<List<HabitModel>> syncRemoteHabits() async {
    final remoteHabits = await _remoteDataSource.fetchHabits();
    // 1. Sunucudan veriyi çek.
    // 2. Çakışmayı önlemek için local cache'i temizle.
    // 3. Yeni verileri locale yaz.
    if (remoteHabits.isNotEmpty) {
      await _localDataSource.clearAll();
    }

    for (var habit in remoteHabits) {
      await _localDataSource.addHabit(habit);
    }

    return _localDataSource.getHabits();
  }

  @override
  Future<void> addHabit(HabitModel habit) async {
    await _localDataSource.addHabit(habit);
    await _remoteDataSource.syncHabit(habit);
  }

  @override
  Future<void> updateHabit(HabitModel habit) async {
    await _localDataSource.updateHabit(habit);
    await _remoteDataSource.syncHabit(habit);
  }

  @override
  Future<void> deleteHabit(String id) async {
    await _localDataSource.deleteHabit(id);
    await _remoteDataSource.deleteHabit(id);
  }
}

final habitLocalDataSourceProvider = Provider<HabitLocalDataSource>((ref) {
  return HabitLocalDataSourceImpl();
});

final habitRemoteDataSourceProvider = Provider<HabitRemoteDataSource>((ref) {
  return HabitFakeRemoteDataSource();
});

final habitRepositoryProvider = Provider<HabitRepository>((ref) {
  final local = ref.watch(habitLocalDataSourceProvider);
  final remote = ref.watch(habitRemoteDataSourceProvider);
  return HabitRepositoryImpl(local, remote);
});
