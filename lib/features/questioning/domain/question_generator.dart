import 'dart:math';

import '../../../core/constants.dart';

class QuestionPair {
  final int a;
  final int b;
  const QuestionPair(this.a, this.b);
}

class QuestionGenerator {
  final Random _random;

  QuestionGenerator({Random? random}) : _random = random ?? Random();

  QuestionPair next({QuestionPair? previous}) {
    QuestionPair candidate;
    do {
      candidate = QuestionPair(
        _random.nextInt(kMaxOperand - kMinOperand + 1) + kMinOperand,
        _random.nextInt(kMaxOperand - kMinOperand + 1) + kMinOperand,
      );
    } while (previous != null &&
        candidate.a == previous.a &&
        candidate.b == previous.b);
    return candidate;
  }
}
