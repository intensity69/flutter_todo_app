import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_internship/main.dart';

void main() {
  testWidgets('Add a task and see it in the list', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    // Verify empty state
    expect(find.text('No tasks yet. Add one!'), findsOneWidget);

    // Open Add Task dialog
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Enter title and description
    await tester.enterText(find.bySemanticsLabel('Title'), 'Test Task');
    await tester.enterText(
        find.bySemanticsLabel('Description'), 'Task Description');

    // Confirm
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    // Verify task added
    expect(find.text('Test Task'), findsOneWidget);
    expect(find.text('Task Description'), findsOneWidget);
  });

  testWidgets('Mark a task complete', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    // Add a task
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.bySemanticsLabel('Title'), 'Complete Me');
    await tester.enterText(
        find.bySemanticsLabel('Description'), 'Testing checkbox');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    // Initially unchecked
    final checkbox = find.byType(Checkbox).first;
    expect(tester.widget<Checkbox>(checkbox).value, false);

    // Tap it
    await tester.tap(checkbox);
    await tester.pumpAndSettle();

    // Should be checked
    expect(tester.widget<Checkbox>(checkbox).value, true);
  });

  testWidgets('Delete a task with confirmation', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    // Add a task
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.bySemanticsLabel('Title'), 'Delete Me');
    await tester.enterText(find.bySemanticsLabel('Description'), 'Remove me');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    // Verify it exists
    expect(find.text('Delete Me'), findsOneWidget);

    // Tap delete icon
    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();

    // Confirmation dialog should appear
    expect(find.text('Delete Task'), findsOneWidget);
    expect(find.text('Are you sure you want to delete this task?'),
        findsOneWidget);

    // Tap "Delete" in dialog
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    // Should be gone
    expect(find.text('Delete Me'), findsNothing);
  });
}
