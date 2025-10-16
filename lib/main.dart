import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:smart_task_manager/core/services/keyword_based_task_categorization_strategy.dart';
import 'package:smart_task_manager/core/services/task_categorization_strategy.dart';
import 'package:smart_task_manager/core/usecases/add_task.dart';
import 'package:smart_task_manager/core/usecases/delete_task.dart';
import 'package:smart_task_manager/core/usecases/get_tasks.dart';
import 'package:smart_task_manager/core/usecases/update_task.dart';
import 'package:smart_task_manager/data/datasources/local_datasource.dart';
import 'package:smart_task_manager/data/repositories/task_repository_impl.dart';
import 'package:smart_task_manager/domain/entities/task.dart';
import 'package:smart_task_manager/domain/repositories/task_repository.dart';
import 'package:smart_task_manager/presentation/viewmodels/task_list_viewmodel.dart';
import 'package:smart_task_manager/presentation/views/task_list_screen.dart';

void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(TaskAdapter());
  Hive.registerAdapter(PriorityAdapter());
  final taskBox = await Hive.openBox<Task>('tasks');

  runApp(MyApp(taskBox: taskBox));
}

class MyApp extends StatelessWidget {
  final Box<Task> taskBox;

  const MyApp({super.key, required this.taskBox});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<LocalDataSource>(
          create: (_) => LocalDataSourceImpl(taskBox: taskBox),
        ),
        ProxyProvider<LocalDataSource, TaskRepository>(
          update: (_, localDataSource, __) =>
              TaskRepositoryImpl(localDataSource: localDataSource),
        ),
        ProxyProvider<TaskRepository, GetTasks>(
          update: (_, repository, __) => GetTasks(repository),
        ),
        ProxyProvider<TaskRepository, AddTask>(
          update: (_, repository, __) => AddTask(repository),
        ),
        ProxyProvider<TaskRepository, UpdateTask>(
          update: (_, repository, __) => UpdateTask(repository),
        ),
        ProxyProvider<TaskRepository, DeleteTask>(
          update: (_, repository, __) => DeleteTask(repository),
        ),
        Provider<TaskCategorizationStrategy>(
          create: (_) => KeywordBasedTaskCategorizationStrategy(),
        ),
        ChangeNotifierProxyProvider<GetTasks, TaskListViewModel>(
          create: (context) => TaskListViewModel(
            getTasks: Provider.of<GetTasks>(context, listen: false),
            addTask: Provider.of<AddTask>(context, listen: false),
            updateTask: Provider.of<UpdateTask>(context, listen: false),
            deleteTask: Provider.of<DeleteTask>(context, listen: false),
            categorizationStrategy: Provider.of<TaskCategorizationStrategy>(
              context,
              listen: false,
            ),
          ),
          update: (context, getTasks, previous) => TaskListViewModel(
            getTasks: getTasks,
            addTask: Provider.of<AddTask>(context, listen: false),
            updateTask: Provider.of<UpdateTask>(context, listen: false),
            deleteTask: Provider.of<DeleteTask>(context, listen: false),
            categorizationStrategy: Provider.of<TaskCategorizationStrategy>(
              context,
              listen: false,
            ),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Smart Task Manager',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const TaskListScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
