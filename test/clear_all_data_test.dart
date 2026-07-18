import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:multiplication_practice/data/db/database.dart';

void main() {
  test('clearAllData wipes sessions and answers', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);

    final sessionId = await db.sessionDao
        .startSession(numQuestions: 1, startedAt: DateTime(2024, 1, 1));
    await db.answerDao.recordAnswer(
      sessionId: sessionId,
      operandA: 2,
      operandB: 3,
      givenAnswer: 6,
      askedAt: DateTime(2024, 1, 1, 12),
      answeredAt: DateTime(2024, 1, 1, 12, 0, 1),
    );

    expect(await db.statsDao.watchPairStats().first, isNotEmpty);

    await db.clearAllData();

    expect(await db.statsDao.watchPairStats().first, isEmpty);
    expect(await db.answerDao.answersForSession(sessionId), isEmpty);
  });
}
