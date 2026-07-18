import 'package:flutter/material.dart';

import '../../domain/question_generator.dart';

class QuestionCard extends StatelessWidget {
  final QuestionPair pair;
  final int questionIndex;
  final int totalQuestions;

  const QuestionCard({
    super.key,
    required this.pair,
    required this.questionIndex,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Question ${questionIndex + 1} of $totalQuestions',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 24),
        Text(
          '${pair.a} × ${pair.b} = ?',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ],
    );
  }
}
