import 'pair_stats.dart';

enum SortMode {
  byPair('By table (A×B)'),
  byFailureRate('By failure rate'),
  byResponseTime('By response time');

  final String label;
  const SortMode(this.label);
}

List<PairStats> sortPairStats(List<PairStats> stats, SortMode mode) {
  final sorted = [...stats];
  switch (mode) {
    case SortMode.byPair:
      sorted.sort((x, y) => x.operandA != y.operandA
          ? x.operandA.compareTo(y.operandA)
          : x.operandB.compareTo(y.operandB));
    case SortMode.byFailureRate:
      sorted.sort((x, y) => _compareDescendingNullsLast(
          x.avgCorrectLastN == null ? null : 1 - x.avgCorrectLastN!,
          y.avgCorrectLastN == null ? null : 1 - y.avgCorrectLastN!));
    case SortMode.byResponseTime:
      sorted.sort((x, y) => _compareDescendingNullsLast(
          x.avgResponseTimeLastN, y.avgResponseTimeLastN));
  }
  return sorted;
}

int _compareDescendingNullsLast(num? a, num? b) {
  if (a == null && b == null) return 0;
  if (a == null) return 1;
  if (b == null) return -1;
  return b.compareTo(a);
}
