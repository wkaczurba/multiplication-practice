import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants.dart';
import '../../../../core/operand_range.dart';
import '../../../../core/utils/practice_range_prefs.dart';
import '../../../../core/utils/question_count_prefs.dart';
import '../../domain/session_controller.dart';

class SessionSetupScreen extends ConsumerStatefulWidget {
  const SessionSetupScreen({super.key});

  @override
  ConsumerState<SessionSetupScreen> createState() => _SessionSetupScreenState();
}

class _SessionSetupScreenState extends ConsumerState<SessionSetupScreen> {
  int _questionCount = kDefaultQuestionCount;
  RangeValues _range = RangeValues(
    kMinOperand.toDouble(),
    kMaxOperand.toDouble(),
  );

  @override
  void initState() {
    super.initState();
    loadLastQuestionCount().then((value) {
      if (mounted) setState(() => _questionCount = value);
    });
    loadLastOperandRange().then((value) {
      if (mounted) {
        setState(() => _range = RangeValues(value.min.toDouble(), value.max.toDouble()));
      }
    });
  }

  void _start() {
    final range = OperandRange(min: _range.start.round(), max: _range.end.round());
    saveLastQuestionCount(_questionCount);
    saveLastOperandRange(range);
    ref.read(sessionControllerProvider.notifier).start(_questionCount, range);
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
          const SizedBox(height: 16),
          Text('Number range: ${_range.start.round()} – ${_range.end.round()}'),
          RangeSlider(
            values: _range,
            min: kMinOperand.toDouble(),
            max: kMaxOperand.toDouble(),
            divisions: kMaxOperand - kMinOperand,
            labels: RangeLabels('${_range.start.round()}', '${_range.end.round()}'),
            onChanged: (value) => setState(() => _range = value),
          ),
          const SizedBox(height: 24),
          FilledButton(onPressed: _start, child: const Text('Start')),
        ],
      ),
    );
  }
}
