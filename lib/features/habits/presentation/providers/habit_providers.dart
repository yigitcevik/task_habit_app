import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/habit_model.dart';
import '../../data/repositories/habit_repository.dart';

enum HabitStateStatus { initial, loading, success, error }

class HabitState {
  final List<HabitModel> habits;
  final HabitStateStatus status;
  final String? errorMessage;

  HabitState({
    required this.habits,
    this.status = HabitStateStatus.initial,
    this.errorMessage,
  });

  HabitState copyWith({
    List<HabitModel>? habits,
    HabitStateStatus? status,
    String? errorMessage,
  }) {
    return HabitState(
      habits: habits ?? this.habits,
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }
}

class HabitNotifier extends StateNotifier<HabitState> {
  final HabitRepository _repository;

  HabitNotifier(this._repository) : super(HabitState(habits: [])) {
    loadHabits();
  }

  Future<void> loadHabits() async {
    final localHabits = _repository.getLocalHabits();

    // Streak sıfırlama kontrolü
    final updatedHabits = localHabits.map((habit) {
      if (habit.isStreakExpired && habit.streak > 0) {
        final resetHabit = habit.copyWith(streak: 0);
        _repository.updateHabit(resetHabit);
        return resetHabit;
      }
      return habit;
    }).toList();

    state = state.copyWith(
      habits: updatedHabits,
      status: HabitStateStatus.loading,
    );

    try {
      final syncedHabits = await _repository.syncRemoteHabits();
      state = state.copyWith(
        habits: syncedHabits,
        status: HabitStateStatus.success,
        errorMessage: null,
      );
    } catch (e) {
      state = state.copyWith(
        status: HabitStateStatus.error,
        errorMessage: e.toString().replaceAll("Exception: ", ""),
      );
    }
  }

  Future<void> retry() async => loadHabits();

  Future<void> addHabit(String title, int targetDays) async {
    final newHabit = HabitModel(
      id: const Uuid().v4(),
      title: title,
      createdAt: DateTime.now(),
      targetDays: targetDays,
    );

    state = state.copyWith(habits: [...state.habits, newHabit]);
    await _repository.addHabit(newHabit);
  }

  Future<void> updateHabitDetails(HabitModel updatedHabit) async {
    final updatedList = [
      for (final h in state.habits)
        if (h.id == updatedHabit.id) updatedHabit else h
    ];
    state = state.copyWith(habits: updatedList);
    await _repository.updateHabit(updatedHabit);
  }

  Future<void> deleteHabit(String id) async {
    final updatedList = state.habits.where((h) => h.id != id).toList();
    state = state.copyWith(habits: updatedList);
    await _repository.deleteHabit(id);
  }

  Future<void> toggleHabit(String id) async {
    final habit = state.habits.firstWhere((h) => h.id == id);
    final now = DateTime.now();

    HabitModel updatedHabit;

    if (habit.isCompletedToday) {
      updatedHabit = habit.copyWith(
        setDateToNull: true,
        streak: (habit.streak > 0) ? habit.streak - 1 : 0,
      );
    } else {
      updatedHabit = habit.copyWith(
        lastCompletedDate: now,
        streak: habit.streak + 1,
      );
    }

    final updatedList = [
      for (final h in state.habits)
        if (h.id == id) updatedHabit else h
    ];

    state = state.copyWith(habits: updatedList);
    await _repository.updateHabit(updatedHabit);
  }
}

final habitNotifierProvider =
    StateNotifierProvider<HabitNotifier, HabitState>((ref) {
  final repository = ref.read(habitRepositoryProvider);
  return HabitNotifier(repository);
});
