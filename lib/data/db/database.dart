import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'daos/answer_dao.dart';
import 'daos/session_dao.dart';
import 'daos/stats_dao.dart';
import 'tables/answers_table.dart';
import 'tables/sessions_table.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [Sessions, Answers],
  daos: [SessionDao, AnswerDao, StatsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  // Stores DateTime columns as ISO-8601 text instead of unix seconds so that
  // answeredAt retains millisecond precision — needed to order same-second
  // answers correctly for the "latest"/"last N" analysis queries.
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);

  /// Wipes all practice history. Intended for the hidden developer menu only
  /// — there is no undo.
  Future<void> clearAllData() {
    return transaction(() async {
      await delete(answers).go();
      await delete(sessions).go();
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationSupportDirectory();
    final file = File(p.join(dir.path, 'multiplication_practice.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
