import 'package:flutter_test/flutter_test.dart';
import 'package:multiplication_practice/core/constants.dart';
import 'package:multiplication_practice/core/operand_range.dart';
import 'package:multiplication_practice/features/questioning/domain/question_generator.dart';

void main() {
  const fullRange = OperandRange(min: kMinOperand, max: kMaxOperand);

  group('QuestionGenerator', () {
    test('always produces operands within the configured range', () {
      final generator = QuestionGenerator();
      for (var i = 0; i < 500; i++) {
        final pair = generator.next(range: fullRange);
        expect(pair.a, inInclusiveRange(kMinOperand, kMaxOperand));
        expect(pair.b, inInclusiveRange(kMinOperand, kMaxOperand));
      }
    });

    test('never repeats the immediately preceding pair', () {
      final generator = QuestionGenerator();
      var previous = generator.next(range: fullRange);
      for (var i = 0; i < 500; i++) {
        final next = generator.next(range: fullRange, previous: previous);
        expect(next.a == previous.a && next.b == previous.b, isFalse);
        previous = next;
      }
    });

    test('respects a narrower custom range', () {
      final generator = QuestionGenerator();
      const range = OperandRange(min: 5, max: 9);
      for (var i = 0; i < 500; i++) {
        final pair = generator.next(range: range);
        expect(pair.a, inInclusiveRange(5, 9));
        expect(pair.b, inInclusiveRange(5, 9));
      }
    });

    test('does not hang when the range only allows one possible pair', () {
      final generator = QuestionGenerator();
      const singleValueRange = OperandRange(min: 7, max: 7);
      final pair = generator.next(
        range: singleValueRange,
        previous: const QuestionPair(7, 7),
      );
      expect(pair.a, 7);
      expect(pair.b, 7);
    });
  });
}
