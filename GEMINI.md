# GEMINI.md

## App Description

This is a smart task manager Flutter application that allows users to manage tasks. The application automatically categorizes tasks based on keywords in the description and suggests priorities based on the task's due date.

## Purpose

The purpose of this application is to provide a simple and intelligent way to manage tasks, reducing the manual effort of organization.

## Implementation Details

### Architecture

The application is built using a layered architecture inspired by Clean Architecture:

- **Presentation Layer:** Contains the UI and ViewModels. It uses the `provider` package for state management and dependency injection.
- **Domain Layer:** Contains the business logic, including use cases and entities.
- **Data Layer:** Contains the repositories and data sources. It uses `hive` for local storage.

### Categorization

The categorization is implemented using the Strategy Pattern. The `KeywordBasedTaskCategorizationStrategy` is the initial implementation, which uses a map of keywords to categorize tasks. This can be replaced by a more advanced AI-based strategy in the future without changing the rest of the application.

### Prioritization

The prioritization is handled by the `PriorityUtil` class, which calculates the priority based on the due date.

### Search

The search functionality is implemented in the `TaskListViewModel` and allows users to filter tasks by title and category.

## File Layout

```
lib/
├── core/
│   ├── services/
│   │   ├── keyword_based_task_categorization_strategy.dart
│   │   └── task_categorization_strategy.dart
│   ├── usecases/
│   │   ├── add_task.dart
│   │   ├── delete_task.dart
│   │   ├── get_tasks.dart
│   │   └── update_task.dart
│   └── utils/
│       └── priority_util.dart
├── data/
│   ├── datasources/
│   │   └── local_datasource.dart
│   └── repositories/
│       └── task_repository_impl.dart
├── domain/
│   ├── entities/
│   │   └── task.dart
│   └── repositories/
│       └── task_repository.dart
├── presentation/
│   ├── viewmodels/
│   │   └── task_list_viewmodel.dart
│   └── views/
│       ├── task_edit_screen.dart
│       └── task_list_screen.dart
└── main.dart
```
