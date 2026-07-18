import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/stats_providers.dart';
import '../widgets/pair_stats_table.dart';
import '../widgets/sort_selector.dart';

class AnalysisScreen extends ConsumerWidget {
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(sortedPairStatsProvider);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SortSelector(),
          const SizedBox(height: 16),
          Expanded(
            child: statsAsync.when(
              data: (stats) => SingleChildScrollView(child: PairStatsTable(stats: stats)),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(child: Text('Error: $error')),
            ),
          ),
        ],
      ),
    );
  }
}
