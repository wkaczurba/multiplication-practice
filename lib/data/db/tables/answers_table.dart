import 'package:drift/drift.dart';

import 'sessions_table.dart';

class Answers extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sessionId => integer().references(Sessions, #id)();
  IntColumn get operandA => integer()();
  IntColumn get operandB => integer()();
  IntColumn get correctAnswer => integer()();
  IntColumn get givenAnswer => integer()();
  BoolColumn get isCorrect => boolean()();
  DateTimeColumn get askedAt => dateTime()();
  DateTimeColumn get answeredAt => dateTime()();
  IntColumn get responseTimeMs => integer()();
}
