import 'package:flutter/material.dart';

import '../../../../core/utils/duration_format.dart';
import '../../domain/pair_stats.dart';

DataRow buildPairStatsRow(PairStats stats) {
  return DataRow(cells: [
    DataCell(Text('${stats.operandA} × ${stats.operandB}')),
    DataCell(_latestResultIcon(stats)),
    DataCell(Text(formatResponseTime(stats.latestResponseTimeMs))),
    DataCell(Text(formatPercent(stats.avgCorrectLastN))),
    DataCell(Text(formatResponseTime(stats.avgResponseTimeLastN?.round()))),
  ]);
}

Widget _latestResultIcon(PairStats stats) {
  if (stats.latestIsCorrect == null) return const Text('—');
  return Icon(
    stats.latestIsCorrect! ? Icons.check_circle : Icons.cancel,
    color: stats.latestIsCorrect! ? Colors.green : Colors.red,
  );
}
