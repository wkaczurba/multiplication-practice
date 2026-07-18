import 'dart:math';

import '../../../core/operand_range.dart';

class QuestionPair {
  final int a;
  final int b;
  const QuestionPair(this.a, this.b);
}

class QuestionGenerator {
  final Random _random;

  QuestionGenerator({Random? random}) : _random = random ?? Random();

  QuestionPair next({required OperandRange range, QuestionPair? previous}) {
    final span = range.max - range.min + 1;
    final onlyOnePossiblePair = span <= 1;

    QuestionPair candidate;
    do {
      candidate = QuestionPair(
        _random.nextInt(span) + range.min,
        _random.nextInt(span) + range.min,
      );
    } while (!onlyOnePossiblePair &&
        previous != null &&
        candidate.a == previous.a &&
        candidate.b == previous.b);
    return candidate;
  }
}
