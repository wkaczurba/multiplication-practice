import 'package:flutter/material.dart';

import '../../../../core/utils/duration_format.dart';
import '../../domain/session_state.dart';

class FeedbackBanner extends StatelessWidget {
  final AnswerRecord answer;

  const FeedbackBanner({super.key, required this.answer});

  @override
  Widget build(BuildContext context) {
    final color = answer.isCorrect ? Colors.green : Colors.red;
    final message = answer.isCorrect ? 'Correct!' : 'Not quite';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(color: color, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            '${answer.pair.a} × ${answer.pair.b} = ${answer.correctAnswer}'
            ' (you said ${answer.givenAnswer})',
          ),
          Text('Response time: ${formatResponseTime(answer.responseTimeMs)}'),
        ],
      ),
    );
  }
}
