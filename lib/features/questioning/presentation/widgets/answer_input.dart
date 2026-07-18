import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AnswerInput extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<int> onSubmit;

  const AnswerInput({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onSubmit,
  });

  void _trySubmit() {
    final value = int.tryParse(controller.text);
    if (value != null) onSubmit(value);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 120,
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            autofocus: true,
            textAlign: TextAlign.center,
            // TextInputType.number breaks Backspace/Arrow keys on Flutter's
            // Linux desktop embedding; .text with a digits-only formatter
            // gives the same numeric-only input without that bug.
            keyboardType: TextInputType.text,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: Theme.of(context).textTheme.headlineMedium,
            decoration: const InputDecoration(border: OutlineInputBorder()),
            onSubmitted: (_) => _trySubmit(),
          ),
        ),
        const SizedBox(width: 16),
        FilledButton(
          onPressed: _trySubmit,
          child: const Text('Submit'),
        ),
      ],
    );
  }
}
