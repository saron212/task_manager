import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/task.dart';
import '../router/task_scope.dart';
import '../widgets/task_item.dart';
import '../widgets/ui_helpers.dart';

class CompletedTasksScreen extends StatelessWidget {
  const CompletedTasksScreen({super.key});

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
          content: Text('Are you sure you want to delete "${task.title}"?'),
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
    final completedTasks = scope.tasks.where((task) => task.isCompleted).toList();

    return Scaffold(
      body: SafeArea(
        child: ScreenContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF8F1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.check_circle_rounded,
                      color: Color(0xFF22A06A),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Completed Tasks',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1F2430),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'A nice record of what you\'ve finished.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => context.goNamed('tasks'),
                  icon: const Icon(Icons.arrow_back_rounded, size: 17),
                  label: const Text('Back to tasks'),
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
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7C5CFC), Color(0xFF9A84F8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x2A7C5CFC),
                      blurRadius: 18,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Tasks completed',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFFEDE8FF),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${completedTasks.length}',
                            style: const TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            completedTasks.isEmpty
                                ? 'No completed tasks yet.'
                                : 'Great work — keep it up!',
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFFF1EDFF),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.emoji_events_rounded,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'My Completed Tasks',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2430),
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: completedTasks.isEmpty
                    ? const SingleChildScrollView(
                        child: EmptyStateCard(
                          icon: Icons.verified_rounded,
                          title: 'Nothing completed yet',
                          message:
                              'When you finish a task, it will show up here so you can see your progress.',
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 24),
                        itemCount: completedTasks.length,
                        itemBuilder: (context, index) {
                          final task = completedTasks[index];
                          return TaskItem(
                            title: task.title,
                            description: task.description,
                            isCompleted: task.isCompleted,
                            timeLabel: taskTimeLabel(task.id, index),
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
            ],
          ),
        ),
      ),
    );
  }
}
