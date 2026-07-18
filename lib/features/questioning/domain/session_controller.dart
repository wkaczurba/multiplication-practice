import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants.dart';
import '../../../core/operand_range.dart';
import '../../../data/db/dao_providers.dart';
import '../../../data/db/daos/answer_dao.dart';
import '../../../data/db/daos/session_dao.dart';
import 'question_generator.dart';
import 'session_state.dart';

final sessionControllerProvider =
    StateNotifierProvider<SessionController, SessionState>((ref) {
  return SessionController(
    sessionDao: ref.watch(sessionDaoProvider),
    answerDao: ref.watch(answerDaoProvider),
  );
});

class SessionController extends StateNotifier<SessionState> {
  final SessionDao _sessionDao;
  final AnswerDao _answerDao;
  final QuestionGenerator _generator;
  OperandRange _range = const OperandRange(min: kMinOperand, max: kMaxOperand);

  SessionController({
    required SessionDao sessionDao,
    required AnswerDao answerDao,
    QuestionGenerator? generator,
  })  : _sessionDao = sessionDao,
        _answerDao = answerDao,
        _generator = generator ?? QuestionGenerator(),
        super(const SessionSetup());

  Future<void> start(int numQuestions, OperandRange range) async {
    _range = range;
    final startedAt = DateTime.now();
    final sessionId = await _sessionDao.startSession(
      numQuestions: numQuestions,
      startedAt: startedAt,
    );
    state = SessionAsking(
      sessionId: sessionId,
      questionIndex: 0,
      totalQuestions: numQuestions,
      pair: _generator.next(range: _range),
      askedAt: DateTime.now(),
      answersSoFar: const [],
    );
  }

  Future<void> submitAnswer(int givenAnswer) async {
    final current = state;
    if (current is! SessionAsking) return;

    final answeredAt = DateTime.now();
    await _answerDao.recordAnswer(
      sessionId: current.sessionId,
      operandA: current.pair.a,
      operandB: current.pair.b,
      givenAnswer: givenAnswer,
      askedAt: current.askedAt,
      answeredAt: answeredAt,
    );

    final record = AnswerRecord(
      pair: current.pair,
      givenAnswer: givenAnswer,
      isCorrect: givenAnswer == current.pair.a * current.pair.b,
      responseTimeMs: answeredAt.difference(current.askedAt).inMilliseconds,
    );
    final updatedAnswers = [...current.answersSoFar, record];

    state = SessionFeedback(
      sessionId: current.sessionId,
      questionIndex: current.questionIndex,
      totalQuestions: current.totalQuestions,
      lastAnswer: record,
      answersSoFar: updatedAnswers,
    );
  }

  Future<void> nextQuestion() async {
    final current = state;
    if (current is! SessionFeedback) return;

    if (current.isLastQuestion) {
      await _sessionDao.finishSession(current.sessionId, DateTime.now());
      state = SessionComplete(current.answersSoFar);
      return;
    }

    state = SessionAsking(
      sessionId: current.sessionId,
      questionIndex: current.questionIndex + 1,
      totalQuestions: current.totalQuestions,
      pair: _generator.next(range: _range, previous: current.lastAnswer.pair),
      askedAt: DateTime.now(),
      answersSoFar: current.answersSoFar,
    );
  }

  void restart() {
    state = const SessionSetup();
  }
}
