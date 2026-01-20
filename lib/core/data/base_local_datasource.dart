import 'package:hive_flutter/hive_flutter.dart';

abstract class BaseLocalDataSource<T> {
  final Box<T> box;

  BaseLocalDataSource(this.box);
  List<T> getAll() => box.values.toList();

  Future<void> save(String id, T item) async {
    await box.put(id, item);
  }

  Future<void> delete(String id) async {
    await box.delete(id);
  }

  Future<void> clearAll() async {
    await box.clear();
  }
}
