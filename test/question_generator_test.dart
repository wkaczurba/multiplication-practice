import 'package:flutter_test/flutter_test.dart';
import 'package:multiplication_practice/core/constants.dart';
import 'package:multiplication_practice/features/questioning/domain/question_generator.dart';

void main() {
  group('QuestionGenerator', () {
    test('always produces operands within the configured range', () {
      final generator = QuestionGenerator();
      for (var i = 0; i < 500; i++) {
        final pair = generator.next();
        expect(pair.a, inInclusiveRange(kMinOperand, kMaxOperand));
        expect(pair.b, inInclusiveRange(kMinOperand, kMaxOperand));
      }
    });

    test('never repeats the immediately preceding pair', () {
      final generator = QuestionGenerator();
      var previous = generator.next();
      for (var i = 0; i < 500; i++) {
        final next = generator.next(previous: previous);
        expect(next.a == previous.a && next.b == previous.b, isFalse);
        previous = next;
      }
    });
  });
}
