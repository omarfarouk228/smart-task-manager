import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:smart_task_manager/core/services/task_categorization_strategy.dart';
import 'package:smart_task_manager/core/usecases/add_task.dart';
import 'package:smart_task_manager/core/usecases/delete_task.dart';
import 'package:smart_task_manager/core/usecases/get_tasks.dart';
import 'package:smart_task_manager/core/usecases/update_task.dart';
import 'package:smart_task_manager/core/utils/priority_util.dart';
import 'package:smart_task_manager/domain/entities/task.dart';

class TaskListViewModel extends ChangeNotifier {
  final GetTasks getTasks;
  final AddTask addTask;
  final UpdateTask updateTask;
  final DeleteTask deleteTask;
  final TaskCategorizationStrategy categorizationStrategy;

  List<Task> _tasks = [];
  List<Task> get tasks => _filteredTasks;

  List<Task> _filteredTasks = [];
  String _searchQuery = '';

  TaskListViewModel({
    required this.getTasks,
    required this.addTask,
    required this.updateTask,
    required this.deleteTask,
    required this.categorizationStrategy,
  });

  Future<void> fetchTasks() async {
    _tasks = await getTasks();
    _filterTasks();
    notifyListeners();
  }

  Future<void> searchTasks(String query) async {
    _searchQuery = query;
    _filterTasks();
    notifyListeners();
  }

  void _filterTasks() {
    if (_searchQuery.isEmpty) {
      _filteredTasks = _tasks;
    } else {
      _filteredTasks = _tasks
          .where(
            (task) =>
                task.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                task.category.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }
  }

  Future<void> addNewTask(
    String title,
    String description,
    DateTime dueDate,
  ) async {
    final category = await categorizationStrategy.categorize(description);
    developer.log('Category: $category');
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
