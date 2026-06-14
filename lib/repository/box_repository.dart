import 'package:hive/hive.dart';
import '../model/task.dart';

class TaskStorage {
  static Box<Task> get _box => Hive.box<Task>("tasks");

  static Future<void> addTask(Task task) async {
    await _box.add(task);
  }

  static List<Task> getTasks() {
    return _box.values.toList();
  }

  static Future<void> deleteTask(int id) async {
    final index = _box.values.toList().indexWhere((t) => t.id == id);
    if (index != -1) {
      await _box.deleteAt(index);
    }
  }

  static Future<void> updateTask(int id, Task updatedTask) async {
    final index = _box.values.toList().indexWhere((t) => t.id == id);
    if (index != -1) {
      await _box.putAt(index, updatedTask);
    }
  }

  static Future<void> clearAll() async {
    await _box.clear();
  }
}