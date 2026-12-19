import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../router/task_scope.dart';
import '../widgets/ui_helpers.dart';

class TaskDetailScreen extends StatelessWidget {
  final String taskId;

  const TaskDetailScreen({
    super.key,
    required this.taskId,
  });

  @override
  Widget build(BuildContext context) {
    final scope = TaskInherited.of(context);
    final task = scope.findTaskById(taskId);

    if (task == null) {
      return Scaffold(
        body: SafeArea(
          child: ScreenContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                _BackButton(onTap: () => context.goNamed('tasks')),
                const SizedBox(height: 24),
                const EmptyStateCard(
                  icon: Icons.search_off_rounded,
                  title: 'Task not found',
                  message:
                      'The task you are looking for does not exist or may have been deleted.',
                ),
                const SizedBox(height: 16),
                Center(
                  child: FilledButton(
                    onPressed: () => context.goNamed('tasks'),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 48),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                    ),
                    child: const Text('Go to Task List'),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final isCompleted = task.isCompleted;
    final statusColor =
        isCompleted ? const Color(0xFF22A06A) : const Color(0xFFF59A3D);
    final statusBg =
        isCompleted ? const Color(0xFFEAF8F1) : const Color(0xFFFFF4E8);

    return Scaffold(
      body: SafeArea(
        child: ScreenContainer(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Row(
                  children: [
                    _BackButton(onTap: () => context.goNamed('tasks')),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Task Details',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1F2430),
                        ),
                      ),
                    ),
                    _IconActionButton(
                      icon: Icons.edit_rounded,
                      tooltip: 'Edit task',
                      onTap: () => context.pushNamed(
                        'edit-task',
                        pathParameters: {'id': task.id},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFFEAECF2)),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x081F2430),
                        blurRadius: 18,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F0FF),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.assignment_rounded,
                              color: Color(0xFF7C5CFC),
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Task',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF7C5CFC),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  task.title,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF1F2430),
                                    height: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const _SectionLabel(label: 'Status'),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: statusBg,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: statusColor.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isCompleted
                                  ? Icons.check_circle_rounded
                                  : Icons.schedule_rounded,
                              size: 18,
                              color: statusColor,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              isCompleted ? 'Completed' : 'Pending',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: statusColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      const _SectionLabel(label: 'Description'),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF9FAFB),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFEEF0F4)),
                        ),
                        child: Text(
                          task.description.isEmpty
                              ? 'No description provided for this task.'
                              : task.description,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.6,
                            color: task.description.isEmpty
                                ? const Color(0xFF9CA3AF)
                                : const Color(0xFF4B5563),
                            fontStyle: task.description.isEmpty
                                ? FontStyle.italic
                                : FontStyle.normal,
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: FilledButton.icon(
                          onPressed: () => context.pushNamed(
                            'edit-task',
                            pathParameters: {'id': task.id},
                          ),
                          icon: const Icon(Icons.edit_rounded),
                          label: const Text('Edit Task'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;

  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: Color(0xFF6B7280),
        letterSpacing: 0.2,
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  final VoidCallback onTap;

  const _BackButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFEAECF2)),
        ),
        child: const Icon(
          Icons.arrow_back_rounded,
          color: Color(0xFF1F2430),
        ),
      ),
    );
  }
}

class _IconActionButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _IconActionButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFF3F0FF),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE6E0FF)),
          ),
          child: Icon(icon, color: const Color(0xFF7C5CFC), size: 20),
        ),
      ),
    );
  }
}
