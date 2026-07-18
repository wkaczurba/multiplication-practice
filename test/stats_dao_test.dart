import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:multiplication_practice/data/db/database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  test('rolling stats only consider the last N answers for a pair', () async {
    final sessionId = await db.sessionDao
        .startSession(numQuestions: 12, startedAt: DateTime(2024, 1, 1));
    final base = DateTime(2024, 1, 1, 12);

    // 12 answers for 3x4=12, oldest (i=0) to newest (i=11).
    // i=0,1 fall outside the last-10 window; i=2 is correct=false but inside
    // the window; i=3..11 are correct=true.
    for (var i = 0; i < 12; i++) {
      final answeredAt = base.add(Duration(milliseconds: (i + 1) * 100));
      final isCorrect = i != 0 && i != 1 && i != 2;
      await db.answerDao.recordAnswer(
        sessionId: sessionId,
        operandA: 3,
        operandB: 4,
        givenAnswer: isCorrect ? 12 : 99,
        askedAt: base,
        answeredAt: answeredAt,
      );
    }

    final stats = await db.statsDao.watchPairStats().first;
    final pair = stats.singleWhere((s) => s.operandA == 3 && s.operandB == 4);

    expect(pair.latestResponseTimeMs, 1200);
    expect(pair.latestIsCorrect, isTrue);
    expect(pair.avgCorrectLastN, closeTo(0.9, 0.0001)); // 9 correct of 10
    expect(pair.avgResponseTimeLastN, closeTo(750, 0.0001)); // avg(300..1200)
  });

  test('pairs with no answers are absent from the stats stream', () async {
    final stats = await db.statsDao.watchPairStats().first;
    expect(stats, isEmpty);
  });
}
