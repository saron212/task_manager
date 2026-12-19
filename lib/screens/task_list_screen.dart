import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/task.dart';
import '../router/task_scope.dart';
import '../widgets/dashboard_widgets.dart';
import '../widgets/task_item.dart';
import '../widgets/ui_helpers.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  Future<void> _confirmDelete(BuildContext context, Task task) async {
    final scope = TaskInherited.of(context);
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text('Delete Task'),
          content: Text(
            'Are you sure you want to delete "${task.title}"? This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => dialogContext.pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => dialogContext.pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFE05A5A),
                minimumSize: const Size(0, 44),
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (shouldDelete == true) {
      await scope.onDeleteTask(task.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Task deleted successfully.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final scope = TaskInherited.of(context);
    final tasks = scope.tasks;
    final pendingTasks = tasks.where((task) => !task.isCompleted).toList();
    final completedCount = tasks.where((task) => task.isCompleted).length;
    final totalCount = tasks.length;
    final pendingCount = pendingTasks.length;
    final progress = totalCount == 0 ? 0.0 : completedCount / totalCount;

    return Scaffold(
      body: SafeArea(
        child: ScreenContainer(
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 96),
            itemCount: pendingTasks.isEmpty ? 2 : pendingTasks.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    const DashboardHeader(),
                    const SizedBox(height: 18),
                    const TaskSearchField(),
                    const SizedBox(height: 18),
                    TaskProgressCard(
                      totalCount: totalCount,
                      completedCount: completedCount,
                      remainingCount: pendingCount,
                      progress: progress,
                    ),
                    const SizedBox(height: 18),
                    DateSelector(selectedDate: DateTime.now()),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'My Daily Tasks',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1F2430),
                            ),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () => context.goNamed('completed'),
                          icon: const Icon(
                            Icons.check_circle_outline_rounded,
                            size: 18,
                          ),
                          label: const Text('View completed'),
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFF7C5CFC),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 6,
                            ),
                            textStyle: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      pendingCount == 0
                          ? 'Add a task to start building your daily plan.'
                          : '$pendingCount active task${pendingCount == 1 ? '' : 's'} from your current task list.',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF9CA3AF),
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],
                );
              }

              if (pendingTasks.isEmpty) {
                return EmptyStateCard(
                  icon: Icons.task_alt_rounded,
                  title: 'No pending tasks',
                  message:
                      'You\'re all caught up! Add a new task and keep your momentum going.',
                  buttonLabel: 'Add your first task',
                  onButtonPressed: () => context.pushNamed('add-task'),
                );
              }

              final task = pendingTasks[index - 1];
              final displayIndex = index - 1;
              return TaskItem(
                title: task.title,
                description: task.description,
                isCompleted: task.isCompleted,
                timeLabel: taskTimeLabel(task.id, displayIndex),
                onToggleCompleted: () {
                  scope.onToggleCompleted(task.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        task.isCompleted
                            ? 'Task marked as pending.'
                            : 'Task marked as completed.',
                      ),
                    ),
                  );
                },
                onEdit: () => context.pushNamed(
                  'edit-task',
                  pathParameters: {'id': task.id},
                ),
                onDelete: () => _confirmDelete(context, task),
                onTap: () => context.pushNamed(
                  'task-detail',
                  pathParameters: {'id': task.id},
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
