import 'question_generator.dart';

class AnswerRecord {
  final QuestionPair pair;
  final int givenAnswer;
  final bool isCorrect;
  final int responseTimeMs;

  const AnswerRecord({
    required this.pair,
    required this.givenAnswer,
    required this.isCorrect,
    required this.responseTimeMs,
  });

  int get correctAnswer => pair.a * pair.b;
}

sealed class SessionState {
  const SessionState();
}

class SessionSetup extends SessionState {
  const SessionSetup();
}

class SessionAsking extends SessionState {
  final int sessionId;
  final int questionIndex;
  final int totalQuestions;
  final QuestionPair pair;
  final DateTime askedAt;
  final List<AnswerRecord> answersSoFar;

  const SessionAsking({
    required this.sessionId,
    required this.questionIndex,
    required this.totalQuestions,
    required this.pair,
    required this.askedAt,
    required this.answersSoFar,
  });
}

class SessionFeedback extends SessionState {
  final int sessionId;
  final int questionIndex;
  final int totalQuestions;
  final AnswerRecord lastAnswer;
  final List<AnswerRecord> answersSoFar;

  const SessionFeedback({
    required this.sessionId,
    required this.questionIndex,
    required this.totalQuestions,
    required this.lastAnswer,
    required this.answersSoFar,
  });

  bool get isLastQuestion => questionIndex + 1 >= totalQuestions;
}

class SessionComplete extends SessionState {
  final List<AnswerRecord> answers;

  const SessionComplete(this.answers);

  int get correctCount => answers.where((a) => a.isCorrect).length;
}
