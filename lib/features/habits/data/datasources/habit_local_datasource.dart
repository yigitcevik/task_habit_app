import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/data/base_local_datasource.dart';
import '../models/habit_model.dart';

abstract class HabitLocalDataSource {
  List<HabitModel> getHabits();
  Future<void> addHabit(HabitModel habit);
  Future<void> updateHabit(HabitModel habit);
  Future<void> deleteHabit(String id);
  Future<void> clearAll();
}

class HabitLocalDataSourceImpl extends BaseLocalDataSource<HabitModel>
    implements HabitLocalDataSource {
  HabitLocalDataSourceImpl()
      : super(Hive.box<HabitModel>(AppConstants.habitBoxName));

  @override
  List<HabitModel> getHabits() => getAll();

  @override
  Future<void> addHabit(HabitModel habit) => save(habit.id, habit);

  @override
  Future<void> updateHabit(HabitModel habit) => save(habit.id, habit);

  @override
  Future<void> deleteHabit(String id) => delete(id);
}
