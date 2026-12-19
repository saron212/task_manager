import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/task.dart';
import '../screens/add_task_screen.dart';
import '../screens/completed_tasks_screen.dart';
import '../screens/edit_task_screen.dart';
import '../screens/task_detail_screen.dart';
import '../screens/task_list_screen.dart';
import '../widgets/app_bottom_navigation_bar.dart';
import 'task_scope.dart';

class TaskManagerApp extends StatefulWidget {
  const TaskManagerApp({super.key});

  @override
  State<TaskManagerApp> createState() => _TaskManagerAppState();
}

class _TaskManagerAppState extends State<TaskManagerApp> {
  final List<Task> _tasks = [];
  int _nextId = 1;
  late final GoRouter _router;
  final ValueNotifier<int> _refreshNotifier = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    _router = _buildRouter();
  }

  @override
  void dispose() {
    _refreshNotifier.dispose();
    _router.dispose();
    super.dispose();
  }

  void _notifyAppChanged() {
    _refreshNotifier.value++;
  }

  void _addTask(String title, String description) {
    setState(() {
      _tasks.add(
        Task(
          id: _nextId.toString(),
          title: title,
          description: description,
          isCompleted: false,
        ),
      );
      _nextId++;
    });
    _notifyAppChanged();
  }

  void _updateTask(String taskId, String title, String description) {
    setState(() {
      final index = _tasks.indexWhere((task) => task.id == taskId);
      if (index != -1) {
        _tasks[index] = _tasks[index].copyWith(
          title: title,
          description: description,
        );
      }
    });
    _notifyAppChanged();
  }

  void _toggleTaskCompleted(String taskId) {
    setState(() {
      final index = _tasks.indexWhere((task) => task.id == taskId);
      if (index != -1) {
        _tasks[index] = _tasks[index].copyWith(
          isCompleted: !_tasks[index].isCompleted,
        );
      }
    });
    _notifyAppChanged();
  }

  Future<void> _deleteTask(String taskId) async {
    setState(() {
      _tasks.removeWhere((task) => task.id == taskId);
    });
    _notifyAppChanged();
  }

  Task? _findTaskById(String id) {
    for (final task in _tasks) {
      if (task.id == id) {
        return task;
      }
    }
    return null;
  }

  GoRouter _buildRouter() {
    return GoRouter(
      initialLocation: '/tasks',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return ScaffoldWithNavBar(navigationShell: navigationShell);
          },
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/tasks',
                  name: 'tasks',
                  builder: (context, state) {
                    return const TaskListScreen();
                  },
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/completed',
                  name: 'completed',
                  builder: (context, state) {
                    return const CompletedTasksScreen();
                  },
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: '/add-task',
          name: 'add-task',
          builder: (context, state) {
            return const AddTaskScreen();
          },
        ),
        GoRoute(
          path: '/edit-task/:id',
          name: 'edit-task',
          builder: (context, state) {
            final taskId = state.pathParameters['id'] ?? '';
            return EditTaskScreen(taskId: taskId);
          },
        ),
        GoRoute(
          path: '/task-detail/:id',
          name: 'task-detail',
          builder: (context, state) {
            final taskId = state.pathParameters['id'] ?? '';
            return TaskDetailScreen(taskId: taskId);
          },
        ),
      ],
      errorBuilder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Page Not Found')),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.search_off, size: 64),
                  const SizedBox(height: 16),
                  const Text('The page you requested was not found.'),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => context.goNamed('tasks'),
                    child: const Text('Go to Task List'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF7C5CFC);
    final base = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    );
    final colorScheme = base.copyWith(
      primary: const Color(0xFF7C5CFC),
      secondary: const Color(0xFF9B8AFB),
      surface: Colors.white,
      onSurface: const Color(0xFF1F2430),
    );

    return TaskInherited(
      notifier: _refreshNotifier,
      tasks: _tasks,
      onAddTask: _addTask,
      onUpdateTask: _updateTask,
      onToggleCompleted: _toggleTaskCompleted,
      onDeleteTask: _deleteTask,
      findTaskById: _findTaskById,
      child: MaterialApp.router(
        title: 'Task Manager',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: colorScheme,
          scaffoldBackgroundColor: const Color(0xFFF6F7FB),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: false,
            foregroundColor: Color(0xFF1F2430),
          ),
          cardTheme: CardThemeData(
            color: Colors.white,
            elevation: 0,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: Color(0xFFEAECF2)),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            labelStyle: const TextStyle(color: Color(0xFF6B7280)),
            hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFF7C5CFC), width: 1.4),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFE57373)),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFE57373), width: 1.4),
            ),
          ),
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF7C5CFC),
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          snackBarTheme: SnackBarThemeData(
            behavior: SnackBarBehavior.floating,
            backgroundColor: const Color(0xFF1F2430),
            contentTextStyle: const TextStyle(color: Colors.white),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          dividerColor: const Color(0xFFEAECF2),
        ),
        routerConfig: _router,
      ),
    );
  }
}

class ScaffoldWithNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const ScaffoldWithNavBar({
    super.key,
    required this.navigationShell,
  });

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: AppBottomNavigationBar(
        selectedIndex: navigationShell.currentIndex == 0 ? 0 : 1,
        onHomeTap: () => _goBranch(0),
        onCompletedTap: () => _goBranch(1),
        onAddTap: () => context.pushNamed('add-task'),
      ),
    );
  }
}
