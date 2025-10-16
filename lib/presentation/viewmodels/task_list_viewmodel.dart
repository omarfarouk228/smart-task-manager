import 'package:flutter/foundation.dart';
import 'package:smart_task_manager/core/usecases/add_task.dart';
import 'package:smart_task_manager/core/usecases/delete_task.dart';
import 'package:smart_task_manager/core/usecases/get_tasks.dart';
import 'package:smart_task_manager/core/usecases/update_task.dart';
import 'package:smart_task_manager/core/services/task_categorization_strategy.dart';
import 'package:smart_task_manager/core/utils/priority_util.dart';
import 'package:smart_task_manager/domain/entities/task.dart';

class TaskListViewModel extends ChangeNotifier {
  final GetTasks getTasks;
  final AddTask addTask;
  final UpdateTask updateTask;
  final DeleteTask deleteTask;
  final TaskCategorizationStrategy categorizationStrategy;

  TaskListViewModel({
    required this.getTasks,
    required this.addTask,
    required this.updateTask,
    required this.deleteTask,
    required this.categorizationStrategy,
  });

  List<Task> _tasks = [];
  List<Task> get tasks => _tasks;

  Future<void> fetchTasks() async {
    _tasks = await getTasks();
    notifyListeners();
  }

  Future<void> addNewTask(
    String title,
    String description,
    DateTime dueDate,
  ) async {
    final category = await categorizationStrategy.categorize(description);
    final priority = PriorityUtil.getPriority(dueDate);
    final newTask = Task(
      id: DateTime.now().toString(),
      title: title,
      description: description,
      dueDate: dueDate,
      priority: priority,
      category: category,
    );
    await addTask(newTask);
    await fetchTasks();
  }

  Future<void> updateExistingTask(Task task) async {
    await updateTask(task);
    await fetchTasks();
  }

  Future<void> deleteExistingTask(String id) async {
    await deleteTask(id);
    await fetchTasks();
  }
}
