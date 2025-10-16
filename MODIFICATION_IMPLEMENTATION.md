# Modification Implementation Plan: Local Storage and Search

This document outlines the phased implementation plan for adding local storage and a search feature to the Smart Task Manager application.

## Journal

**Phase 1: Setup and Hive Integration**

- Added `hive`, `hive_flutter`, `hive_generator`, and `build_runner` dependencies.
- Encountered and resolved a dependency conflict between `json_serializable` and `hive_generator` by running `flutter pub add` with all dev dependencies at once.
- Encountered and resolved a `build_runner` issue by deleting the `.dart_tool` directory and running `flutter pub get` again.
- Annotated the `Task` and `Priority` models for Hive.
- Generated the `TypeAdapter` for the `Task` class.
- Initialized Hive in the `main()` function.
- Fixed analyzer issues.

**Phase 2: Local Data Source Implementation**

- Updated `LocalDataSource` to work with the `Task` entity.
- Implemented `LocalDataSourceImpl` to use the Hive box.
- Removed the obsolete `TaskModel`.
- Updated `TaskRepositoryImpl` to work directly with the `Task` entity.
- Updated `main.dart` to provide the `taskBox` to `LocalDataSourceImpl`.

**Phase 3: Search UI**

- Added a search icon to the `AppBar`.
- Implemented the logic to toggle between the title and a `TextField` for search input.

**Phase 4: Search Logic**

- Added search logic to the `TaskListViewModel`.
- Connected the search `TextField` to the `TaskListViewModel`.
- Fixed analyzer issues in the `TaskListViewModel`.

## Phase 1: Setup and Hive Integration

- [x] Run all tests to ensure the project is in a good state before starting modifications.
- [x] Add `hive`, `hive_flutter`, `hive_generator`, and `build_runner` dependencies to `pubspec.yaml`.
- [x] Annotate the `Task` class with `@HiveType` and its fields with `@HiveField`.
- [x] Create a `PriorityAdapter` for the `Priority` enum.
- [x] Generate the `TypeAdapter` for the `Task` class by running `build_runner`.
- [x] Initialize `hive` in the `main()` function, register the adapters, and open a box for tasks.
- [x] Create/modify unit tests for testing the code added or modified in this phase, if relevant.
- [x] Run the `dart_fix` tool to clean up the code.
- [x] Run the `analyze_files` tool one more time and fix any issues.
- [x] Run any tests to make sure they all pass.
- [x] Run `dart_format` to make sure that the formatting is correct.
- [x] Re-read the `MODIFICATION_IMPLEMENTATION.md` file to see what, if anything, has changed in the implementation plan, and if it has changed, take care of anything the changes imply.
- [x] Update the `MODIFICATION_IMPLEMENTATION.md` file with the current state, including any learnings, surprises, or deviations in the Journal section. Check off any checkboxes of items that have been completed.
- [x] Use `git diff` to verify the changes that have been made, and create a suitable commit message for any changes, following any guidelines you have about commit messages. Be sure to properly escape dollar signs and backticks, and present the change message to the user for approval.
- [x] Wait for approval. Don't commit the changes or move on to the next phase of implementation until the user approves the commit.
- [x] After committing the change, if an app is running, use the `hot_reload` tool to reload it.

## Phase 2: Local Data Source Implementation

- [x] Modify the `LocalDataSource` interface to reflect the use of Hive (if necessary).
- [x] Implement the `LocalDataSourceImpl` to use the Hive box for all CRUD operations (Create, Read, Update, Delete).
- [x] Create/modify unit tests for testing the code added or modified in this phase, if relevant.
- [x] Run the `dart_fix` tool to clean up the code.
- [x] Run the `analyze_files` tool one more time and fix any issues.
- [x] Run any tests to make sure they all pass.
- [x] Run `dart_format` to make sure that the formatting is correct.
- [x] Re-read the `MODIFICATION_IMPLEMENTATION.md` file to see what, if anything, has changed in the implementation plan, and if it has changed, take care of anything the changes imply.
- [x] Update the `MODIFICATION_IMPLEMENTATION.md` file with the current state, including any learnings, surprises, or deviations in the Journal section. Check off any checkboxes of items that have been completed.
- [x] Use `git diff` to verify the changes that have been made, and create a suitable commit message for any changes, following any guidelines you have about commit messages. Be sure to properly escape dollar signs and backticks, and present the change message to the user for approval.
- [x] Wait for approval. Don't commit the changes or move on to the next phase of implementation until the user approves the commit.
- [x] After committing the change, if an app is running, use the `hot_reload` tool to reload it.

## Phase 3: Search UI

- [x] Add a search icon to the `AppBar` of the `TaskListScreen`.
- [x] Implement the logic to toggle between the title and a `TextField` for search input when the search icon is tapped.
- [x] Add a clear button to the search `TextField`.
- [x] Create/modify unit tests for testing the code added or modified in this phase, if relevant.
- [x] Run the `dart_fix` tool to clean up the code.
- [x] Run the `analyze_files` tool one more time and fix any issues.
- [x] Run any tests to make sure they all pass.
- [x] Run `dart_format` to make sure that the formatting is correct.
- [x] Re-read the `MODIFICATION_IMPLEMENTATION.md` file to see what, if anything, has changed in the implementation plan, and if it has changed, take care of anything the changes imply.
- [x] Update the `MODIFICATION_IMPLEMENTATION.md` file with the current state, including any learnings, surprises, or deviations in the Journal section. Check off any checkboxes of items that have been completed.
- [x] Use `git diff` to verify the changes that have been made, and create a suitable commit message for any changes, following any guidelines you have about commit messages. Be sure to properly escape dollar signs and backticks, and present the change message to the user for approval.
- [x] Wait for approval. Don't commit the changes or move on to the next phase of implementation until the user approves the commit.
- [x] After committing the change, if an app is running, use the `hot_reload` tool to reload it.

## Phase 4: Search Logic

- [x] Add a `searchQuery` property and a `searchTasks` method to the `TaskListViewModel`.
- [x] Implement the filtering logic in the `searchTasks` method to filter tasks by title and category.
- [x] Connect the search `TextField` to the `searchTasks` method to trigger the search on each keystroke.
- [x] Create/modify unit tests for testing the code added or modified in this phase, if relevant.
- [x] Run the `dart_fix` tool to clean up the code.
- [x] Run the `analyze_files` tool one more time and fix any issues.
- [x] Run any tests to make sure they all pass.
- [x] Run `dart_format` to make sure that the formatting is correct.
- [ ] Re-read the `MODIFICATION_IMPLEMENTATION.md` file to see what, if anything, has changed in the implementation plan, and if it has changed, take care of anything the changes imply.
- [ ] Update the `MODIFICATION_IMPLEMENTATION.md` file with the current state, including any learnings, surprises, or deviations in the Journal section. Check off any checkboxes of items that have been completed.
- [ ] Use `git diff` to verify the changes that have been made, and create a suitable commit message for any changes, following any guidelines you have about commit messages. Be sure to properly escape dollar signs and backticks, and present the change message to the user for approval.
- [ ] Wait for approval. Don't commit the changes or move on to the next phase of implementation until the user approves the commit.
- [ ] After committing the change, if an app is running, use the `hot_reload` tool to reload it.

## Phase 5: Finalization

- [ ] Update the `README.md` file with relevant information from the modification (if any).
- [ ] Update the `GEMINI.md` file in the project directory so that it still correctly describes the app, its purpose, and implementation details and the layout of the files.
- [ ] Ask the user to inspect the package (and running app, if any) and say if they are satisfied with it, or if any modifications are needed.
