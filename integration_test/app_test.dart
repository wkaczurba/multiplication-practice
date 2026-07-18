import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:multiplication_practice/app.dart';
import 'package:multiplication_practice/data/db/database.dart';
import 'package:multiplication_practice/data/db/database_provider.dart';
import 'package:multiplication_practice/features/questioning/domain/session_controller.dart';
import 'package:multiplication_practice/features/questioning/domain/session_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('play a full session, then inspect Results', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    addTearDown(container.dispose);
    addTearDown(db.close);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MultiplicationPracticeApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Start'), findsOneWidget);

    // Push the question-count slider down to its minimum for a fast test.
    await tester.drag(find.byType(Slider), const Offset(-1000, 0));
    await tester.pumpAndSettle();

    // Narrow the operand range to 5-9 to verify the range picker is honored.
    final rangeSlider = tester.widget<RangeSlider>(find.byType(RangeSlider));
    rangeSlider.onChanged!(const RangeValues(5, 9));
    await tester.pumpAndSettle();
    expect(find.text('Number range: 5 – 9'), findsOneWidget);

    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();

    var state = container.read(sessionControllerProvider);
    expect(state, isA<SessionAsking>());
    final totalQuestions = (state as SessionAsking).totalQuestions;

    for (var i = 0; i < totalQuestions; i++) {
      state = container.read(sessionControllerProvider);
      expect(state, isA<SessionAsking>());
      final pair = (state as SessionAsking).pair;
      expect(pair.a, inInclusiveRange(5, 9));
      expect(pair.b, inInclusiveRange(5, 9));

      await tester.enterText(find.byType(TextField), '${pair.a * pair.b}');
      await tester.tap(find.text('Submit'));
      await tester.pumpAndSettle();

      expect(find.text('Correct!'), findsOneWidget);

      final isLast = i == totalQuestions - 1;
      await tester.tap(find.text(isLast ? 'See results' : 'Next'));
      await tester.pumpAndSettle();
    }

    expect(find.text('Session complete!'), findsOneWidget);
    expect(find.text('Score: $totalQuestions / $totalQuestions'), findsOneWidget);

    await tester.tap(find.text('View all results'));
    await tester.pumpAndSettle();

    // The Results tab shows the full A x B grid with the sort controls.
    expect(find.text('By table (A×B)'), findsOneWidget);
    expect(find.text('By failure rate'), findsOneWidget);
    expect(find.textContaining('×'), findsWidgets);

    await tester.tap(find.text('By failure rate'));
    await tester.pumpAndSettle();
    expect(find.text('By failure rate'), findsOneWidget);

    // Every question was answered correctly, so the grid should show at
    // least one "correct" icon before the data gets wiped below.
    expect(find.byIcon(Icons.check_circle), findsWidgets);

    // The hidden developer gesture: long-press the app title to delete results.
    await tester.longPress(find.text('Multiplication Practice'));
    await tester.pumpAndSettle();
    expect(find.text('Delete all results?'), findsOneWidget);

    await tester.tap(find.text('Delete all results'));
    await tester.pumpAndSettle();

    expect(find.text('All results deleted.'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsNothing);
    expect(find.byIcon(Icons.cancel), findsNothing);
  });
}
