import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/sessions_table.dart';

part 'session_dao.g.dart';

@DriftAccessor(tables: [Sessions])
class SessionDao extends DatabaseAccessor<AppDatabase> with _$SessionDaoMixin {
  SessionDao(super.db);

  Future<int> startSession({required int numQuestions, required DateTime startedAt}) {
    return into(sessions).insert(
      SessionsCompanion.insert(startedAt: startedAt, numQuestions: numQuestions),
    );
  }

  Future<void> finishSession(int sessionId, DateTime finishedAt) {
    return (update(sessions)..where((s) => s.id.equals(sessionId)))
        .write(SessionsCompanion(finishedAt: Value(finishedAt)));
  }
}
