import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/session_controller.dart';
import '../../domain/session_state.dart';
import '../widgets/score_table.dart';

class SessionSummaryScreen extends ConsumerWidget {
  final SessionComplete result;
  final VoidCallback onViewResults;

  const SessionSummaryScreen({
    super.key,
    required this.result,
    required this.onViewResults,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = result.answers.length;
    final correct = result.correctCount;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Session complete!', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'Score: $correct / $total',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            ScoreTable(answers: result.answers),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              children: [
                FilledButton(
                  onPressed: () => ref.read(sessionControllerProvider.notifier).restart(),
                  child: const Text('Practice again'),
                ),
                OutlinedButton(
                  onPressed: onViewResults,
                  child: const Text('View all results'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
