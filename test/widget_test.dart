import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:study_board/main.dart';

void main() {
  testWidgets('Add, filter, complete and remove a task', (tester) async {
    await tester.pumpWidget(const StudyBoard());
    final field = find.byType(TextField);
    await tester.enterText(field, '   ');
    await tester.tap(find.byTooltip('Add task'));
    await tester.pumpAndSettle();
    expect(find.text('1 of 4 complete'), findsOneWidget);
    await tester.enterText(field, '  Practice Dart  ');
    await tester.tap(find.byTooltip('Add task'));
    await tester.pumpAndSettle();
    expect(find.text('Practice Dart'), findsOneWidget);
    await tester.tap(find.text('Pending'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(find.text('Practice Dart'), findsNothing);
    expect(find.text('2 of 5 complete'), findsOneWidget);
    await tester.tap(find.text('All tasks'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Delete task').first);
    await tester.pumpAndSettle();
    expect(find.text('Practice Dart'), findsNothing);
    expect(find.text('1 of 4 complete'), findsOneWidget);
  });
}
