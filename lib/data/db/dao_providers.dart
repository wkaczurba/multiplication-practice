import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'daos/answer_dao.dart';
import 'daos/session_dao.dart';
import 'daos/stats_dao.dart';
import 'database_provider.dart';

final sessionDaoProvider = Provider<SessionDao>((ref) {
  return SessionDao(ref.watch(databaseProvider));
});

final answerDaoProvider = Provider<AnswerDao>((ref) {
  return AnswerDao(ref.watch(databaseProvider));
});

final statsDaoProvider = Provider<StatsDao>((ref) {
  return StatsDao(ref.watch(databaseProvider));
});
