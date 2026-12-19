import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../router/task_scope.dart';
import '../widgets/task_form.dart';
import '../widgets/ui_helpers.dart';

class EditTaskScreen extends StatelessWidget {
  final String taskId;

  const EditTaskScreen({
    super.key,
    required this.taskId,
  });

  Future<void> _handleSubmit(
    BuildContext context,
    String taskId,
    String title,
    String description,
  ) async {
    TaskInherited.of(context).onUpdateTask(taskId, title, description);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task updated successfully.')),
      );
      context.goNamed('tasks');
    }
  }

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
                      'The task you are trying to edit does not exist or may have been deleted.',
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Edit Task',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1F2430),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Update the details and keep things on track.',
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
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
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
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F0FF),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.edit_rounded,
                              color: Color(0xFF7C5CFC),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'Task details',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1F2430),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Make your changes below, then save the task.',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                      const SizedBox(height: 24),
                      TaskForm(
                        initialTitle: task.title,
                        initialDescription: task.description,
                        submitButtonText: 'Save Changes',
                        onSubmit: (title, description) =>
                            _handleSubmit(context, task.id, title, description),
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
