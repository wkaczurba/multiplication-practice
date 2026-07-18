import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/session_controller.dart';
import '../domain/session_state.dart';
import 'screens/question_screen.dart';
import 'screens/session_setup_screen.dart';
import 'screens/session_summary_screen.dart';

class QuestioningModule extends ConsumerWidget {
  final VoidCallback onViewResults;

  const QuestioningModule({super.key, required this.onViewResults});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(sessionControllerProvider);

    return switch (state) {
      SessionSetup() => const SessionSetupScreen(),
      SessionAsking() || SessionFeedback() => const QuestionScreen(),
      SessionComplete() => SessionSummaryScreen(result: state, onViewResults: onViewResults),
    };
  }
}
