import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/session_controller.dart';
import '../../domain/session_state.dart';
import '../widgets/answer_input.dart';
import '../widgets/feedback_banner.dart';
import '../widgets/question_card.dart';

class QuestionScreen extends ConsumerStatefulWidget {
  const QuestionScreen({super.key});

  @override
  ConsumerState<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends ConsumerState<QuestionScreen> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(sessionControllerProvider);
    final notifier = ref.read(sessionControllerProvider.notifier);

    ref.listen(sessionControllerProvider, (previous, next) {
      if (next is SessionAsking) {
        _controller.clear();
        _focusNode.requestFocus();
      }
    });

    return switch (state) {
      SessionAsking(:final pair, :final questionIndex, :final totalQuestions) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              QuestionCard(
                pair: pair,
                questionIndex: questionIndex,
                totalQuestions: totalQuestions,
              ),
              const SizedBox(height: 32),
              AnswerInput(
                controller: _controller,
                focusNode: _focusNode,
                onSubmit: notifier.submitAnswer,
              ),
            ],
          ),
        ),
      SessionFeedback(
        :final lastAnswer,
        :final questionIndex,
        :final totalQuestions,
        :final isLastQuestion
      ) =>
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              QuestionCard(
                pair: lastAnswer.pair,
                questionIndex: questionIndex,
                totalQuestions: totalQuestions,
              ),
              const SizedBox(height: 32),
              FeedbackBanner(answer: lastAnswer),
              const SizedBox(height: 24),
              FilledButton(
                autofocus: true,
                onPressed: notifier.nextQuestion,
                child: Text(isLastQuestion ? 'See results' : 'Next'),
              ),
            ],
          ),
        ),
      _ => const SizedBox.shrink(),
    };
  }
}
