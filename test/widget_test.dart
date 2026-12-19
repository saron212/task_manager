import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_manager/router/app_router.dart';
import 'package:task_manager/widgets/task_item.dart';

Future<void> _pumpApp(
  WidgetTester tester, {
  Size size = const Size(1200, 2200),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(const TaskManagerApp());
  await tester.pumpAndSettle();
}

Future<void> _addTask(
  WidgetTester tester, {
  required String title,
  String description = '',
}) async {
  await tester.tap(find.byIcon(Icons.add_rounded).last);
  await tester.pumpAndSettle();

  await tester.enterText(find.byType(TextFormField).at(0), title);
  await tester.enterText(find.byType(TextFormField).at(1), description);
  await tester.ensureVisible(find.text('Save Task'));
  await tester.tap(find.text('Save Task'));
  await tester.pump();
  await tester.pump();
  await tester.pumpAndSettle();
}

Future<void> _openCompleted(WidgetTester tester) async {
  final navCompleted = find.ancestor(
    of: find.text('Completed'),
    matching: find.byType(InkWell),
  );
  await tester.tap(navCompleted.last);
  await tester.pumpAndSettle();
}

Finder _taskCheckbox(String title) {
  final taskItem = find.ancestor(
    of: find.text(title),
    matching: find.byType(TaskItem),
  );
  return find.descendant(
    of: taskItem,
    matching: find.byWidgetPredicate(
      (widget) =>
          widget is Container &&
          widget.constraints?.minWidth == 24 &&
          widget.constraints?.maxWidth == 24,
    ),
  );
}

void main() {
  testWidgets('App loads and can add a task', (WidgetTester tester) async {
    await _pumpApp(tester);

    expect(find.text('Task Manager'), findsOneWidget);
    expect(find.text('Good morning, Saron!'), findsOneWidget);
    expect(find.text('Task in Progress'), findsOneWidget);
    expect(find.text('My Daily Tasks'), findsOneWidget);
    expect(find.text('No pending tasks'), findsOneWidget);

    await _addTask(tester, title: 'Buy milk', description: '2 liters');

    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('No pending tasks'), findsNothing);
  });

  testWidgets('Editing an existing task updates the task',
      (WidgetTester tester) async {
    await _pumpApp(tester);
    await _addTask(tester, title: 'Buy milk', description: '2 liters');

    await tester.tap(find.text('Edit').first);
    await tester.pumpAndSettle();

    expect(find.text('Edit Task'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Buy bread');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'Whole wheat',
    );
    await tester.ensureVisible(find.text('Save Changes'));
    await tester.tap(find.text('Save Changes'));
    await tester.pump();
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text('Buy bread'), findsOneWidget);
    expect(find.text('Buy milk'), findsNothing);
  });

  testWidgets('Deleting a task after confirmation removes it',
      (WidgetTester tester) async {
    await _pumpApp(tester);
    await _addTask(tester, title: 'Temporary task');

    await tester.tap(find.text('Delete').first);
    await tester.pumpAndSettle();

    expect(find.text('Delete Task'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text('Temporary task'), findsNothing);
    expect(find.text('No pending tasks'), findsOneWidget);
  });

  testWidgets('Marking a task completed shows feedback and moves it',
      (WidgetTester tester) async {
    await _pumpApp(tester);
    await _addTask(tester, title: 'Finish report');

    await tester.tap(_taskCheckbox('Finish report'));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text('No pending tasks'), findsOneWidget);

    await _openCompleted(tester);

    expect(find.text('My Completed Tasks'), findsOneWidget);
    expect(find.text('Finish report'), findsOneWidget);
  });

  testWidgets('Completed task can be marked pending again',
      (WidgetTester tester) async {
    await _pumpApp(tester);
    await _addTask(tester, title: 'Wash car');

    await tester.tap(_taskCheckbox('Wash car'));
    await tester.pump();
    await tester.pumpAndSettle();

    await _openCompleted(tester);
    expect(find.text('Wash car'), findsOneWidget);

    await tester.tap(_taskCheckbox('Wash car'));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text('Nothing completed yet'), findsOneWidget);

    await tester.ensureVisible(find.text('Back to tasks'));
    await tester.tap(find.text('Back to tasks'));
    await tester.pumpAndSettle();

    expect(find.text('Wash car'), findsOneWidget);
  });

  testWidgets('Opening task details shows task information',
      (WidgetTester tester) async {
    await _pumpApp(tester);
    await _addTask(tester, title: 'Read book', description: 'Chapter 1');

    await tester.tap(find.text('Read book'));
    await tester.pumpAndSettle();

    expect(find.text('Task Details'), findsOneWidget);
    expect(find.text('Read book'), findsOneWidget);
    expect(find.text('Chapter 1'), findsOneWidget);
    expect(find.text('Edit Task'), findsOneWidget);
  });

  testWidgets('Invalid task ID shows not-found state',
      (WidgetTester tester) async {
    await _pumpApp(tester);

    final router = tester
        .widget<MaterialApp>(find.byType(MaterialApp).first)
        .routerConfig!;
    (router as dynamic).goNamed('task-detail', pathParameters: {'id': '999'});
    await tester.pumpAndSettle();

    expect(find.text('Task not found'), findsOneWidget);
    expect(find.text('Go to Task List'), findsOneWidget);
  });

  testWidgets('Tasks remain available when switching between Tasks and Completed',
      (WidgetTester tester) async {
    await _pumpApp(tester);
    await _addTask(tester, title: 'Persistent task');

    await _openCompleted(tester);
    expect(find.text('My Completed Tasks'), findsOneWidget);

    final navHome = find.widgetWithText(InkWell, 'Home');
    await tester.ensureVisible(navHome);
    await tester.tap(navHome);
    await tester.pumpAndSettle();

    expect(find.text('Good morning, Saron!'), findsOneWidget);
    expect(find.text('Persistent task'), findsOneWidget);
  });
}
