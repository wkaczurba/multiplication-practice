import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/db/dao_providers.dart';
import 'pair_stats.dart';
import 'sort_mode.dart';

final pairStatsProvider = StreamProvider<List<PairStats>>((ref) {
  final dao = ref.watch(statsDaoProvider);
  return dao.watchPairStats().map(PairStats.mergeWithFullGrid);
});

final sortModeProvider = StateProvider<SortMode>((ref) => SortMode.byPair);

final sortedPairStatsProvider = Provider<AsyncValue<List<PairStats>>>((ref) {
  final statsAsync = ref.watch(pairStatsProvider);
  final sortMode = ref.watch(sortModeProvider);
  return statsAsync.whenData((stats) => sortPairStats(stats, sortMode));
});
