import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:multiplication_practice/app.dart';
import 'package:multiplication_practice/data/db/database.dart';
import 'package:multiplication_practice/data/db/database_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('shows the practice setup screen on launch', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final db = AppDatabase.forTesting(NativeDatabase.memory());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const MultiplicationPracticeApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Multiplication Practice'), findsWidgets);
    expect(find.text('Start'), findsOneWidget);

    await db.close();
  });
}
