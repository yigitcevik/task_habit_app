import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import '../../../../core/constants/app_strings.dart';
import '../models/task_model.dart';

abstract class TaskRemoteDataSource {
  Future<List<TaskModel>> fetchTasks();
  Future<void> syncTask(TaskModel task);
  Future<void> deleteTask(String id);
}

class TaskFakeRemoteDataSource implements TaskRemoteDataSource {
  Future<File> get _serverFile async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/default_server_tasks.json');
  }

  Future<void> _initializeIfNeeded() async {
    final file = await _serverFile;

    if (!await file.exists()) {
      final defaultJson =
          await rootBundle.loadString('assets/default_server_tasks.json');
      await file.writeAsString(defaultJson);
    }
  }

  Future<List<TaskModel>> _readFromFile() async {
    await _initializeIfNeeded();

    try {
      final file = await _serverFile;
      final content = await file.readAsString();
      final List<dynamic> jsonList = jsonDecode(content);
      return jsonList.map((e) => TaskModel.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> _writeToFile(List<TaskModel> tasks) async {
    final file = await _serverFile;
    final jsonList = tasks.map((e) => e.toJson()).toList();
    await file.writeAsString(jsonEncode(jsonList));
  }

  @override
  Future<List<TaskModel>> fetchTasks() async {
    // API gecikmesini simüle etmek için 2 saniye bekletiyoruz.
    await Future.delayed(const Duration(seconds: 2));

    // %10 ihtimalle rastgele sunucu hatası fırlatıyoruz.
    if (Random().nextDouble() < 0.1) {
      throw Exception(AppStrings.taskServerError);
    }

    return _readFromFile();
  }

  @override
  Future<void> syncTask(TaskModel task) async {
    await Future.delayed(const Duration(milliseconds: 500));

    var serverTasks = await _readFromFile();

    final index = serverTasks.indexWhere((t) => t.id == task.id);
    if (index >= 0) {
      serverTasks[index] = task;
    } else {
      serverTasks.add(task);
    }

    await _writeToFile(serverTasks);
  }

  @override
  Future<void> deleteTask(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    var serverTasks = await _readFromFile();
    serverTasks.removeWhere((t) => t.id == id);
    await _writeToFile(serverTasks);
  }
}
