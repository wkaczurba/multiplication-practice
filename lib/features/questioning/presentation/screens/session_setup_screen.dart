import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants.dart';
import '../../../../core/utils/question_count_prefs.dart';
import '../../domain/session_controller.dart';

class SessionSetupScreen extends ConsumerStatefulWidget {
  const SessionSetupScreen({super.key});

  @override
  ConsumerState<SessionSetupScreen> createState() => _SessionSetupScreenState();
}

class _SessionSetupScreenState extends ConsumerState<SessionSetupScreen> {
  int _questionCount = kDefaultQuestionCount;

  @override
  void initState() {
    super.initState();
    loadLastQuestionCount().then((value) {
      if (mounted) setState(() => _questionCount = value);
    });
  }

  void _start() {
    saveLastQuestionCount(_questionCount);
    ref.read(sessionControllerProvider.notifier).start(_questionCount);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Multiplication Practice', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 32),
          Text('Number of questions: $_questionCount'),
          Slider(
            value: _questionCount.toDouble(),
            min: 5,
            max: 50,
            divisions: 9,
            label: '$_questionCount',
            onChanged: (value) => setState(() => _questionCount = value.round()),
          ),
          const SizedBox(height: 24),
          FilledButton(onPressed: _start, child: const Text('Start')),
        ],
      ),
    );
  }
}
