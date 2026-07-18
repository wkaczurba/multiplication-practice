import '../../../core/constants.dart';
import '../../../data/db/daos/stats_dao.dart';

class PairStats {
  final int operandA;
  final int operandB;
  final int? latestResponseTimeMs;
  final bool? latestIsCorrect;
  final double? avgCorrectLastN;
  final double? avgResponseTimeLastN;

  const PairStats({
    required this.operandA,
    required this.operandB,
    required this.latestResponseTimeMs,
    required this.latestIsCorrect,
    required this.avgCorrectLastN,
    required this.avgResponseTimeLastN,
  });

  bool get hasData => latestIsCorrect != null;

  static List<PairStats> mergeWithFullGrid(List<PairStatRow> rows) {
    final byPair = {for (final row in rows) (row.operandA, row.operandB): row};

    return [
      for (var a = kMinOperand; a <= kMaxOperand; a++)
        for (var b = kMinOperand; b <= kMaxOperand; b++)
          _fromRow(a, b, byPair[(a, b)]),
    ];
  }

  static PairStats _fromRow(int a, int b, PairStatRow? row) {
    return PairStats(
      operandA: a,
      operandB: b,
      latestResponseTimeMs: row?.latestResponseTimeMs,
      latestIsCorrect: row?.latestIsCorrect,
      avgCorrectLastN: row?.avgCorrectLastN,
      avgResponseTimeLastN: row?.avgResponseTimeLastN,
    );
  }
}
