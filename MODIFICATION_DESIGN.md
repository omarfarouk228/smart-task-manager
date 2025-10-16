# Modification Design Document: Local Storage and Search

## Overview

This document outlines the design for implementing a persistent local storage solution and a task search feature in the Smart Task Manager application. The goal is to enhance the user experience by ensuring data persistence across app sessions and providing an efficient way to find tasks.

## Analysis of the Goal or Problem

Currently, the application uses an in-memory data source, which means all tasks are lost when the app is closed. This makes the app impractical for real-world use. Additionally, as the number of tasks grows, it becomes difficult for users to find specific tasks without a search functionality.

The two main problems to solve are:
1.  **Data Persistence:** Task data needs to be saved locally on the device.
2.  **Task Search:** Users need a way to filter tasks by title and category.

## Alternatives Considered

### Local Storage

| Solution | Pros | Cons |
| --- | --- | --- |
| `hive` | - Fast and lightweight<br>- Easy to use API<br>- Cross-platform | - NoSQL, not ideal for complex relational data |
| `sqflite` | - SQL-based, good for structured data<br>- Mature and well-supported | - More boilerplate code<br>- Steeper learning curve |
| `shared_preferences` | - Very simple for key-value data | - Not suitable for storing lists of complex objects |

For this project, `hive` is the best choice because it provides a good balance of performance and ease of use for storing a list of `Task` objects.

### Search Implementation

| Approach | Pros | Cons |
| --- | --- | --- |
| Filter on each keystroke | - Real-time feedback<br>- Good user experience | - Can be resource-intensive for large datasets |
| Filter on submit | - Less resource-intensive | - Less immediate feedback |

For a better user experience, we will implement the search on each keystroke.

## Detailed Design

### Local Storage with Hive

1.  **Dependencies:** Add `hive`, `hive_flutter`, `hive_generator`, and `build_runner` to `pubspec.yaml`.
2.  **Data Model:** The `Task` and `Priority` enums will be adapted for Hive.
    *   The `Task` class will be annotated with `@HiveType` and its fields with `@HiveField`.
    *   A `TypeAdapter` for `Task` and `Priority` will be generated using `hive_generator`.
3.  **Initialization:**
    *   Hive will be initialized in the `main()` function.
    *   The generated `TaskAdapter` and a new `PriorityAdapter` will be registered.
    *   A Hive box will be opened to store the tasks.
4.  **Data Source:**
    *   `LocalDataSource` will be updated to interact with the Hive box.
    *   The implementation in `LocalDataSourceImpl` will be changed from an in-memory list to use Hive for all CRUD operations (Create, Read, Update, Delete).

#### Mermaid Diagram: Local Storage

```mermaid
classDiagram
    class Task {
        +String id
        +String title
        +String description
        +DateTime dueDate
        +Priority priority
        +String category
        +bool isCompleted
    }
    class Priority {
        <<enumeration>>
        high
        medium
        low
    }
    class LocalDataSource {
        <<interface>>
        +Future<List<Task>> getTasks()
        +Future<void> saveTask(Task task)
        +Future<void> deleteTask(String id)
    }
    class LocalDataSourceImpl {
        -Box<Task> taskBox
        +Future<List<Task>> getTasks()
        +Future<void> saveTask(Task task)
        +Future<void> deleteTask(String id)
    }
    class Hive
    Task --|> HiveObject
    LocalDataSourceImpl ..> Hive : uses
```

### Search Feature

1.  **UI:**
    *   An `IconButton` with a search icon will be added to the `AppBar` of the `TaskListScreen`.
    *   When the search icon is tapped, the `AppBar` will transform into a `TextField` for search input.
    *   A "clear" button will be included in the `TextField` to clear the search query.
2.  **State Management:**
    *   The `TaskListViewModel` will manage the search query and the filtered list of tasks.
    *   A new `searchTasks` method will be added to the `TaskListViewModel`.
3.  **Filtering Logic:**
    *   The `searchTasks` method will filter the tasks based on the search query.
    *   The filtering will be case-insensitive and will match the query against the task's `title` and `category`.
    *   The search will be triggered on each keystroke.

#### Mermaid Diagram: Search Feature

```mermaid
sequenceDiagram
    participant User
    participant TaskListScreen
    participant TaskListViewModel
    User->>TaskListScreen: Taps search icon
    TaskListScreen->>TaskListScreen: Shows search TextField
    User->>TaskListScreen: Enters search query
    TaskListScreen->>TaskListViewModel: calls searchTasks(query)
    TaskListViewModel->>TaskListViewModel: Filters tasks
    TaskListViewModel->>TaskListScreen: Notifies listeners
    TaskListScreen->>TaskListScreen: Rebuilds with filtered tasks
```

## Summary of the Design

The proposed design will introduce a persistent local storage system using `hive` and a search feature to filter tasks. The `hive` implementation will involve updating the data model, creating a `TypeAdapter`, and modifying the data source. The search feature will be implemented in the `AppBar` and will filter tasks in real-time based on user input.

## References

*   **Hive Documentation:** [https://docs.hivedb.dev/](https://docs.hivedb.dev/)
*   **Flutter Search Bar Tutorial:** [https://flutter.dev/docs/cookbook/lists/search-bar](https://flutter.dev/docs/cookbook/lists/search-bar)
