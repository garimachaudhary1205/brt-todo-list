import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:brt_todo_list/main.dart';

void main() {
  testWidgets('shows empty state, then adds and completes a task',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    // Empty state is visible initially.
    expect(find.text('No tasks yet'), findsOneWidget);

    // Add a task.
    await tester.enterText(find.byType(TextField), 'Buy milk');
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();

    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('No tasks yet'), findsNothing);
    expect(find.text('1 of 1 remaining'), findsOneWidget);

    // Toggle it complete via the checkbox.
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(find.text('0 of 1 remaining'), findsOneWidget);

    // Delete it.
    await tester.tap(find.byIcon(Icons.delete_outline_rounded));
    await tester.pump();
    expect(find.text('No tasks yet'), findsOneWidget);
  });
}
