import 'package:flutter/material.dart';

import '../features/analysis/presentation/screens/analysis_screen.dart';
import '../features/questioning/presentation/questioning_module.dart';
import 'developer_menu_trigger.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _tabIndex = 0;

  void _goToResults() => setState(() => _tabIndex = 1);

  @override
  Widget build(BuildContext context) {
    final pages = [
      QuestioningModule(onViewResults: _goToResults),
      const AnalysisScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const DeveloperMenuTrigger(
          child: Text('Multiplication Practice'),
        ),
      ),
      body: IndexedStack(index: _tabIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (index) => setState(() => _tabIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.school), label: 'Practice'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Results'),
        ],
      ),
    );
  }
}
