import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/answers_table.dart';

part 'answer_dao.g.dart';

@DriftAccessor(tables: [Answers])
class AnswerDao extends DatabaseAccessor<AppDatabase> with _$AnswerDaoMixin {
  AnswerDao(super.db);

  Future<int> recordAnswer({
    required int sessionId,
    required int operandA,
    required int operandB,
    required int givenAnswer,
    required DateTime askedAt,
    required DateTime answeredAt,
  }) {
    final correctAnswer = operandA * operandB;
    return into(answers).insert(
      AnswersCompanion.insert(
        sessionId: sessionId,
        operandA: operandA,
        operandB: operandB,
        correctAnswer: correctAnswer,
        givenAnswer: givenAnswer,
        isCorrect: givenAnswer == correctAnswer,
        askedAt: askedAt,
        answeredAt: answeredAt,
        responseTimeMs: answeredAt.difference(askedAt).inMilliseconds,
      ),
    );
  }

  Future<List<Answer>> answersForSession(int sessionId) {
    return (select(answers)..where((a) => a.sessionId.equals(sessionId))).get();
  }
}
