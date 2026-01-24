import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import '../../../../core/constants/app_strings.dart';
import '../models/habit_model.dart';

abstract class HabitRemoteDataSource {
  Future<List<HabitModel>> fetchHabits();
  Future<void> syncHabit(HabitModel habit);
  Future<void> deleteHabit(String id);
}

class HabitFakeRemoteDataSource implements HabitRemoteDataSource {
  Future<File> get _serverFile async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/default_server_habits.json');
  }

  Future<void> _initializeIfNeeded() async {
    final file = await _serverFile;

    if (!await file.exists()) {
      final defaultJson =
          await rootBundle.loadString('assets/default_server_habits.json');
      await file.writeAsString(defaultJson);
    }
  }

  Future<List<HabitModel>> _readFromFile() async {
    await _initializeIfNeeded();

    try {
      final file = await _serverFile;
      final content = await file.readAsString();
      final List<dynamic> jsonList = jsonDecode(content);
      return jsonList.map((e) => HabitModel.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> _writeToFile(List<HabitModel> habits) async {
    final file = await _serverFile;
    final jsonList = habits.map((e) => e.toJson()).toList();
    await file.writeAsString(jsonEncode(jsonList));
  }

  @override
  Future<List<HabitModel>> fetchHabits() async {
    // API gecikmesini simüle etmek için 2 saniye bekletiyoruz.
    await Future.delayed(const Duration(seconds: 2));

    // %10 ihtimalle rastgele sunucu hatası fırlatıyoruz.
    if (Random().nextDouble() < 0.1) {
      throw Exception(AppStrings.habitServerError);
    }

    return _readFromFile();
  }

  @override
  Future<void> syncHabit(HabitModel habit) async {
    await Future.delayed(const Duration(milliseconds: 500));

    var serverHabits = await _readFromFile();

    final index = serverHabits.indexWhere((h) => h.id == habit.id);
    if (index >= 0) {
      serverHabits[index] = habit;
    } else {
      serverHabits.add(habit);
    }

    await _writeToFile(serverHabits);
  }

  @override
  Future<void> deleteHabit(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    var serverHabits = await _readFromFile();
    serverHabits.removeWhere((h) => h.id == id);
    await _writeToFile(serverHabits);
  }
}
