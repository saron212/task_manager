# Task Manager App

## Project Name
Task Manager App

## About
Task Manager App is a simple Flutter application that helps users keep track of their daily tasks. Users can add, edit, complete, view, and delete tasks in a clean and easy-to-use interface. The app uses local in-memory state, so tasks are available while the app is running.

## Screenshots

### Task List Screen
![Task List Screen](screenshots/task_list.jpg)

### Add Task Screen
![Add Task Screen](screenshots/add_task.jpg)

### Completed Tasks Screen
![Completed Tasks Screen](screenshots/completed_tasks.jpg)

## Widgets and Concepts Used
- GoRouter
- Named Routes
- Route Parameters
- StatefulShellRoute / Indexed Navigation
- AlertDialog
- Form
- TextFormField
- TextEditingController
- SnackBar
- ListView.builder
- FormState
- Form Validators
- setState
- Reusable Widgets
- StatefulWidget

## Features
- View pending tasks
- View completed tasks
- Add a new task
- Edit an existing task
- View task details
- Mark tasks as completed or pending with feedback
- Delete tasks with confirmation
- Form validation and loading/disabled submit state
- User feedback with SnackBars

## Project Structure
```text
lib/
  main.dart
  models/
    task.dart
  router/
    app_router.dart
    task_scope.dart
  screens/
    add_task_screen.dart
    completed_tasks_screen.dart
    edit_task_screen.dart
    task_detail_screen.dart
    task_list_screen.dart
  widgets/
    app_bottom_navigation_bar.dart
    dashboard_widgets.dart
    task_form.dart
    task_item.dart
    ui_helpers.dart
test/
  widget_test.dart
```

## How to Run
1. Open the project folder.
2. Run `flutter pub get`
3. Run `flutter run`

## Notes
- This project uses `setState` for state management.
- This project uses `go_router` for navigation.
- Tasks are stored in local app memory only and are not saved after the app closes.
- No Git repository/commits were created by this audit/fix pass.
