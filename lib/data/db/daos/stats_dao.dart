import 'package:drift/drift.dart';

import '../../../core/constants.dart';
import '../database.dart';
import '../tables/answers_table.dart';

part 'stats_dao.g.dart';

class PairStatRow {
  final int operandA;
  final int operandB;
  final int? latestResponseTimeMs;
  final bool? latestIsCorrect;
  final double? avgCorrectLastN;
  final double? avgResponseTimeLastN;

  const PairStatRow({
    required this.operandA,
    required this.operandB,
    required this.latestResponseTimeMs,
    required this.latestIsCorrect,
    required this.avgCorrectLastN,
    required this.avgResponseTimeLastN,
  });
}

const _pairStatsSql = '''
WITH ranked AS (
  SELECT operand_a, operand_b, is_correct, response_time_ms, answered_at,
    ROW_NUMBER() OVER (
      PARTITION BY operand_a, operand_b ORDER BY answered_at DESC
    ) AS rn
  FROM answers
)
SELECT operand_a, operand_b,
  MAX(CASE WHEN rn = 1 THEN response_time_ms END) AS latest_response_time_ms,
  MAX(CASE WHEN rn = 1 THEN is_correct END) AS latest_is_correct,
  AVG(CASE WHEN rn <= ?1 THEN is_correct END) AS avg_correct_last_n,
  AVG(CASE WHEN rn <= ?1 THEN response_time_ms END) AS avg_response_time_last_n
FROM ranked
GROUP BY operand_a, operand_b
''';

@DriftAccessor(tables: [Answers])
class StatsDao extends DatabaseAccessor<AppDatabase> with _$StatsDaoMixin {
  StatsDao(super.db);

  Stream<List<PairStatRow>> watchPairStats() {
    return db
        .customSelect(
          _pairStatsSql,
          variables: [Variable.withInt(kRollingStatsWindow)],
          readsFrom: {answers},
        )
        .watch()
        .map((rows) => rows.map(_rowToPairStat).toList());
  }

  PairStatRow _rowToPairStat(QueryRow row) {
    final latestCorrectRaw = row.data['latest_is_correct'];
    return PairStatRow(
      operandA: row.read<int>('operand_a'),
      operandB: row.read<int>('operand_b'),
      latestResponseTimeMs: row.readNullable<int>('latest_response_time_ms'),
      latestIsCorrect: latestCorrectRaw == null ? null : latestCorrectRaw != 0,
      avgCorrectLastN: row.readNullable<double>('avg_correct_last_n'),
      avgResponseTimeLastN: row.readNullable<double>('avg_response_time_last_n'),
    );
  }
}
