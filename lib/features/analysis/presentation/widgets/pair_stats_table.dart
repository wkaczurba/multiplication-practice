import 'package:flutter/material.dart';

import '../../domain/pair_stats.dart';
import 'pair_stats_row.dart';

class PairStatsTable extends StatelessWidget {
  final List<PairStats> stats;

  const PairStatsTable({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('A×B')),
          DataColumn(label: Text('Latest')),
          DataColumn(label: Text('Latest time')),
          DataColumn(label: Text('Avg correct (10)')),
          DataColumn(label: Text('Avg time (10)')),
        ],
        rows: [for (final s in stats) buildPairStatsRow(s)],
      ),
    );
  }
}
