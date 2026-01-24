import 'package:flutter_test/flutter_test.dart';
import 'package:task_habit_app/features/habits/data/models/habit_model.dart';

void main() {
  group('Habit Model Mantık Testleri', () {
    test('isCompletedToday getter should return true if date is today', () {
      final now = DateTime.now();

      final habit = HabitModel(
        id: '1',
        title: 'Test Habit',
        createdAt: now,
        lastCompletedDate: now,
      );

      expect(habit.isCompletedToday, true);
    });

    test('isCompletedToday should return false if date was yesterday', () {
      final now = DateTime.now();
      final yesterday = now.subtract(const Duration(hours: 12));

      final habit = HabitModel(
        id: '1',
        title: 'Test Habit',
        createdAt: now,
        lastCompletedDate: yesterday,
      );

      expect(habit.isCompletedToday, false);
    });

    test('copyWith setDateToNull should verify uncheck logic', () {
      final now = DateTime.now();

      final habit = HabitModel(
        id: '1',
        title: 'Test Habit',
        createdAt: now,
        lastCompletedDate: now,
      );

      final updatedHabit = habit.copyWith(setDateToNull: true);

      expect(updatedHabit.lastCompletedDate, null);
      expect(updatedHabit.isCompletedToday, false);
    });
  });
}
