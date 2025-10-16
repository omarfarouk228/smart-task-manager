import 'package:hive/hive.dart';
import 'package:smart_task_manager/domain/entities/task.dart';

abstract class LocalDataSource {
  Future<List<Task>> getTasks();
  Future<void> saveTask(Task task);
  Future<void> deleteTask(String id);
}

class LocalDataSourceImpl implements LocalDataSource {
  final Box<Task> taskBox;

  LocalDataSourceImpl({required this.taskBox});

  @override
  Future<List<Task>> getTasks() async {
    return taskBox.values.toList();
  }

  @override
  Future<void> saveTask(Task task) async {
    await taskBox.put(task.id, task);
  }

  @override
  Future<void> deleteTask(String id) async {
    await taskBox.delete(id);
  }
}
