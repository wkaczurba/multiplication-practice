import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'navigation/home_shell.dart';

class MultiplicationPracticeApp extends StatelessWidget {
  const MultiplicationPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multiplication Practice',
      theme: buildAppTheme(),
      home: const HomeShell(),
    );
  }
}
