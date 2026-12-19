import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskInherited extends InheritedNotifier<ValueNotifier<int>> {
  final List<Task> tasks;
  final void Function(String title, String description) onAddTask;
  final void Function(String taskId, String title, String description) onUpdateTask;
  final void Function(String taskId) onToggleCompleted;
  final Future<void> Function(String taskId) onDeleteTask;
  final Task? Function(String id) findTaskById;

  const TaskInherited({
    super.key,
    required super.notifier,
    required this.tasks,
    required this.onAddTask,
    required this.onUpdateTask,
    required this.onToggleCompleted,
    required this.onDeleteTask,
    required this.findTaskById,
    required super.child,
  });

  static TaskInherited of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<TaskInherited>();
    assert(scope != null, 'TaskInherited not found');
    return scope!;
  }
}
