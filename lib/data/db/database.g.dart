// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
      'started_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _finishedAtMeta =
      const VerificationMeta('finishedAt');
  @override
  late final GeneratedColumn<DateTime> finishedAt = GeneratedColumn<DateTime>(
      'finished_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _numQuestionsMeta =
      const VerificationMeta('numQuestions');
  @override
  late final GeneratedColumn<int> numQuestions = GeneratedColumn<int>(
      'num_questions', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, profileId, startedAt, finishedAt, numQuestions];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(Insertable<Session> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('finished_at')) {
      context.handle(
          _finishedAtMeta,
          finishedAt.isAcceptableOrUnknown(
              data['finished_at']!, _finishedAtMeta));
    }
    if (data.containsKey('num_questions')) {
      context.handle(
          _numQuestionsMeta,
          numQuestions.isAcceptableOrUnknown(
              data['num_questions']!, _numQuestionsMeta));
    } else if (isInserting) {
      context.missing(_numQuestionsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}profile_id'])!,
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}started_at'])!,
      finishedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}finished_at']),
      numQuestions: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}num_questions'])!,
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final int id;
  final int profileId;
  final DateTime startedAt;
  final DateTime? finishedAt;
  final int numQuestions;
  const Session(
      {required this.id,
      required this.profileId,
      required this.startedAt,
      this.finishedAt,
      required this.numQuestions});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profile_id'] = Variable<int>(profileId);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<DateTime>(finishedAt);
    }
    map['num_questions'] = Variable<int>(numQuestions);
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      startedAt: Value(startedAt),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
      numQuestions: Value(numQuestions),
    );
  }

  factory Session.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      id: serializer.fromJson<int>(json['id']),
      profileId: serializer.fromJson<int>(json['profileId']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      finishedAt: serializer.fromJson<DateTime?>(json['finishedAt']),
      numQuestions: serializer.fromJson<int>(json['numQuestions']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profileId': serializer.toJson<int>(profileId),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'finishedAt': serializer.toJson<DateTime?>(finishedAt),
      'numQuestions': serializer.toJson<int>(numQuestions),
    };
  }

  Session copyWith(
          {int? id,
          int? profileId,
          DateTime? startedAt,
          Value<DateTime?> finishedAt = const Value.absent(),
          int? numQuestions}) =>
      Session(
        id: id ?? this.id,
        profileId: profileId ?? this.profileId,
        startedAt: startedAt ?? this.startedAt,
        finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
        numQuestions: numQuestions ?? this.numQuestions,
      );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      finishedAt:
          data.finishedAt.present ? data.finishedAt.value : this.finishedAt,
      numQuestions: data.numQuestions.present
          ? data.numQuestions.value
          : this.numQuestions,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('numQuestions: $numQuestions')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, profileId, startedAt, finishedAt, numQuestions);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.startedAt == this.startedAt &&
          other.finishedAt == this.finishedAt &&
          other.numQuestions == this.numQuestions);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<int> id;
  final Value<int> profileId;
  final Value<DateTime> startedAt;
  final Value<DateTime?> finishedAt;
  final Value<int> numQuestions;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.numQuestions = const Value.absent(),
  });
  SessionsCompanion.insert({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    required DateTime startedAt,
    this.finishedAt = const Value.absent(),
    required int numQuestions,
  })  : startedAt = Value(startedAt),
        numQuestions = Value(numQuestions);
  static Insertable<Session> custom({
    Expression<int>? id,
    Expression<int>? profileId,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? finishedAt,
    Expression<int>? numQuestions,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (startedAt != null) 'started_at': startedAt,
      if (finishedAt != null) 'finished_at': finishedAt,
      if (numQuestions != null) 'num_questions': numQuestions,
    });
  }

  SessionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? profileId,
      Value<DateTime>? startedAt,
      Value<DateTime?>? finishedAt,
      Value<int>? numQuestions}) {
    return SessionsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      numQuestions: numQuestions ?? this.numQuestions,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<DateTime>(finishedAt.value);
    }
    if (numQuestions.present) {
      map['num_questions'] = Variable<int>(numQuestions.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('numQuestions: $numQuestions')
          ..write(')'))
        .toString();
  }
}

class $AnswersTable extends Answers with TableInfo<$AnswersTable, Answer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnswersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _sessionIdMeta =
      const VerificationMeta('sessionId');
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
      'session_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES sessions (id)'));
  static const VerificationMeta _operandAMeta =
      const VerificationMeta('operandA');
  @override
  late final GeneratedColumn<int> operandA = GeneratedColumn<int>(
      'operand_a', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _operandBMeta =
      const VerificationMeta('operandB');
  @override
  late final GeneratedColumn<int> operandB = GeneratedColumn<int>(
      'operand_b', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _correctAnswerMeta =
      const VerificationMeta('correctAnswer');
  @override
  late final GeneratedColumn<int> correctAnswer = GeneratedColumn<int>(
      'correct_answer', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _givenAnswerMeta =
      const VerificationMeta('givenAnswer');
  @override
  late final GeneratedColumn<int> givenAnswer = GeneratedColumn<int>(
      'given_answer', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isCorrectMeta =
      const VerificationMeta('isCorrect');
  @override
  late final GeneratedColumn<bool> isCorrect = GeneratedColumn<bool>(
      'is_correct', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_correct" IN (0, 1))'));
  static const VerificationMeta _askedAtMeta =
      const VerificationMeta('askedAt');
  @override
  late final GeneratedColumn<DateTime> askedAt = GeneratedColumn<DateTime>(
      'asked_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _answeredAtMeta =
      const VerificationMeta('answeredAt');
  @override
  late final GeneratedColumn<DateTime> answeredAt = GeneratedColumn<DateTime>(
      'answered_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _responseTimeMsMeta =
      const VerificationMeta('responseTimeMs');
  @override
  late final GeneratedColumn<int> responseTimeMs = GeneratedColumn<int>(
      'response_time_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        sessionId,
        operandA,
        operandB,
        correctAnswer,
        givenAnswer,
        isCorrect,
        askedAt,
        answeredAt,
        responseTimeMs
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'answers';
  @override
  VerificationContext validateIntegrity(Insertable<Answer> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(_sessionIdMeta,
          sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta));
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('operand_a')) {
      context.handle(_operandAMeta,
          operandA.isAcceptableOrUnknown(data['operand_a']!, _operandAMeta));
    } else if (isInserting) {
      context.missing(_operandAMeta);
    }
    if (data.containsKey('operand_b')) {
      context.handle(_operandBMeta,
          operandB.isAcceptableOrUnknown(data['operand_b']!, _operandBMeta));
    } else if (isInserting) {
      context.missing(_operandBMeta);
    }
    if (data.containsKey('correct_answer')) {
      context.handle(
          _correctAnswerMeta,
          correctAnswer.isAcceptableOrUnknown(
              data['correct_answer']!, _correctAnswerMeta));
    } else if (isInserting) {
      context.missing(_correctAnswerMeta);
    }
    if (data.containsKey('given_answer')) {
      context.handle(
          _givenAnswerMeta,
          givenAnswer.isAcceptableOrUnknown(
              data['given_answer']!, _givenAnswerMeta));
    } else if (isInserting) {
      context.missing(_givenAnswerMeta);
    }
    if (data.containsKey('is_correct')) {
      context.handle(_isCorrectMeta,
          isCorrect.isAcceptableOrUnknown(data['is_correct']!, _isCorrectMeta));
    } else if (isInserting) {
      context.missing(_isCorrectMeta);
    }
    if (data.containsKey('asked_at')) {
      context.handle(_askedAtMeta,
          askedAt.isAcceptableOrUnknown(data['asked_at']!, _askedAtMeta));
    } else if (isInserting) {
      context.missing(_askedAtMeta);
    }
    if (data.containsKey('answered_at')) {
      context.handle(
          _answeredAtMeta,
          answeredAt.isAcceptableOrUnknown(
              data['answered_at']!, _answeredAtMeta));
    } else if (isInserting) {
      context.missing(_answeredAtMeta);
    }
    if (data.containsKey('response_time_ms')) {
      context.handle(
          _responseTimeMsMeta,
          responseTimeMs.isAcceptableOrUnknown(
              data['response_time_ms']!, _responseTimeMsMeta));
    } else if (isInserting) {
      context.missing(_responseTimeMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Answer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Answer(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      sessionId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}session_id'])!,
      operandA: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}operand_a'])!,
      operandB: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}operand_b'])!,
      correctAnswer: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}correct_answer'])!,
      givenAnswer: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}given_answer'])!,
      isCorrect: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_correct'])!,
      askedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}asked_at'])!,
      answeredAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}answered_at'])!,
      responseTimeMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}response_time_ms'])!,
    );
  }

  @override
  $AnswersTable createAlias(String alias) {
    return $AnswersTable(attachedDatabase, alias);
  }
}

class Answer extends DataClass implements Insertable<Answer> {
  final int id;
  final int sessionId;
  final int operandA;
  final int operandB;
  final int correctAnswer;
  final int givenAnswer;
  final bool isCorrect;
  final DateTime askedAt;
  final DateTime answeredAt;
  final int responseTimeMs;
  const Answer(
      {required this.id,
      required this.sessionId,
      required this.operandA,
      required this.operandB,
      required this.correctAnswer,
      required this.givenAnswer,
      required this.isCorrect,
      required this.askedAt,
      required this.answeredAt,
      required this.responseTimeMs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<int>(sessionId);
    map['operand_a'] = Variable<int>(operandA);
    map['operand_b'] = Variable<int>(operandB);
    map['correct_answer'] = Variable<int>(correctAnswer);
    map['given_answer'] = Variable<int>(givenAnswer);
    map['is_correct'] = Variable<bool>(isCorrect);
    map['asked_at'] = Variable<DateTime>(askedAt);
    map['answered_at'] = Variable<DateTime>(answeredAt);
    map['response_time_ms'] = Variable<int>(responseTimeMs);
    return map;
  }

  AnswersCompanion toCompanion(bool nullToAbsent) {
    return AnswersCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      operandA: Value(operandA),
      operandB: Value(operandB),
      correctAnswer: Value(correctAnswer),
      givenAnswer: Value(givenAnswer),
      isCorrect: Value(isCorrect),
      askedAt: Value(askedAt),
      answeredAt: Value(answeredAt),
      responseTimeMs: Value(responseTimeMs),
    );
  }

  factory Answer.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Answer(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<int>(json['sessionId']),
      operandA: serializer.fromJson<int>(json['operandA']),
      operandB: serializer.fromJson<int>(json['operandB']),
      correctAnswer: serializer.fromJson<int>(json['correctAnswer']),
      givenAnswer: serializer.fromJson<int>(json['givenAnswer']),
      isCorrect: serializer.fromJson<bool>(json['isCorrect']),
      askedAt: serializer.fromJson<DateTime>(json['askedAt']),
      answeredAt: serializer.fromJson<DateTime>(json['answeredAt']),
      responseTimeMs: serializer.fromJson<int>(json['responseTimeMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<int>(sessionId),
      'operandA': serializer.toJson<int>(operandA),
      'operandB': serializer.toJson<int>(operandB),
      'correctAnswer': serializer.toJson<int>(correctAnswer),
      'givenAnswer': serializer.toJson<int>(givenAnswer),
      'isCorrect': serializer.toJson<bool>(isCorrect),
      'askedAt': serializer.toJson<DateTime>(askedAt),
      'answeredAt': serializer.toJson<DateTime>(answeredAt),
      'responseTimeMs': serializer.toJson<int>(responseTimeMs),
    };
  }

  Answer copyWith(
          {int? id,
          int? sessionId,
          int? operandA,
          int? operandB,
          int? correctAnswer,
          int? givenAnswer,
          bool? isCorrect,
          DateTime? askedAt,
          DateTime? answeredAt,
          int? responseTimeMs}) =>
      Answer(
        id: id ?? this.id,
        sessionId: sessionId ?? this.sessionId,
        operandA: operandA ?? this.operandA,
        operandB: operandB ?? this.operandB,
        correctAnswer: correctAnswer ?? this.correctAnswer,
        givenAnswer: givenAnswer ?? this.givenAnswer,
        isCorrect: isCorrect ?? this.isCorrect,
        askedAt: askedAt ?? this.askedAt,
        answeredAt: answeredAt ?? this.answeredAt,
        responseTimeMs: responseTimeMs ?? this.responseTimeMs,
      );
  Answer copyWithCompanion(AnswersCompanion data) {
    return Answer(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      operandA: data.operandA.present ? data.operandA.value : this.operandA,
      operandB: data.operandB.present ? data.operandB.value : this.operandB,
      correctAnswer: data.correctAnswer.present
          ? data.correctAnswer.value
          : this.correctAnswer,
      givenAnswer:
          data.givenAnswer.present ? data.givenAnswer.value : this.givenAnswer,
      isCorrect: data.isCorrect.present ? data.isCorrect.value : this.isCorrect,
      askedAt: data.askedAt.present ? data.askedAt.value : this.askedAt,
      answeredAt:
          data.answeredAt.present ? data.answeredAt.value : this.answeredAt,
      responseTimeMs: data.responseTimeMs.present
          ? data.responseTimeMs.value
          : this.responseTimeMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Answer(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('operandA: $operandA, ')
          ..write('operandB: $operandB, ')
          ..write('correctAnswer: $correctAnswer, ')
          ..write('givenAnswer: $givenAnswer, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('askedAt: $askedAt, ')
          ..write('answeredAt: $answeredAt, ')
          ..write('responseTimeMs: $responseTimeMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      sessionId,
      operandA,
      operandB,
      correctAnswer,
      givenAnswer,
      isCorrect,
      askedAt,
      answeredAt,
      responseTimeMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Answer &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.operandA == this.operandA &&
          other.operandB == this.operandB &&
          other.correctAnswer == this.correctAnswer &&
          other.givenAnswer == this.givenAnswer &&
          other.isCorrect == this.isCorrect &&
          other.askedAt == this.askedAt &&
          other.answeredAt == this.answeredAt &&
          other.responseTimeMs == this.responseTimeMs);
}

class AnswersCompanion extends UpdateCompanion<Answer> {
  final Value<int> id;
  final Value<int> sessionId;
  final Value<int> operandA;
  final Value<int> operandB;
  final Value<int> correctAnswer;
  final Value<int> givenAnswer;
  final Value<bool> isCorrect;
  final Value<DateTime> askedAt;
  final Value<DateTime> answeredAt;
  final Value<int> responseTimeMs;
  const AnswersCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.operandA = const Value.absent(),
    this.operandB = const Value.absent(),
    this.correctAnswer = const Value.absent(),
    this.givenAnswer = const Value.absent(),
    this.isCorrect = const Value.absent(),
    this.askedAt = const Value.absent(),
    this.answeredAt = const Value.absent(),
    this.responseTimeMs = const Value.absent(),
  });
  AnswersCompanion.insert({
    this.id = const Value.absent(),
    required int sessionId,
    required int operandA,
    required int operandB,
    required int correctAnswer,
    required int givenAnswer,
    required bool isCorrect,
    required DateTime askedAt,
    required DateTime answeredAt,
    required int responseTimeMs,
  })  : sessionId = Value(sessionId),
        operandA = Value(operandA),
        operandB = Value(operandB),
        correctAnswer = Value(correctAnswer),
        givenAnswer = Value(givenAnswer),
        isCorrect = Value(isCorrect),
        askedAt = Value(askedAt),
        answeredAt = Value(answeredAt),
        responseTimeMs = Value(responseTimeMs);
  static Insertable<Answer> custom({
    Expression<int>? id,
    Expression<int>? sessionId,
    Expression<int>? operandA,
    Expression<int>? operandB,
    Expression<int>? correctAnswer,
    Expression<int>? givenAnswer,
    Expression<bool>? isCorrect,
    Expression<DateTime>? askedAt,
    Expression<DateTime>? answeredAt,
    Expression<int>? responseTimeMs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (operandA != null) 'operand_a': operandA,
      if (operandB != null) 'operand_b': operandB,
      if (correctAnswer != null) 'correct_answer': correctAnswer,
      if (givenAnswer != null) 'given_answer': givenAnswer,
      if (isCorrect != null) 'is_correct': isCorrect,
      if (askedAt != null) 'asked_at': askedAt,
      if (answeredAt != null) 'answered_at': answeredAt,
      if (responseTimeMs != null) 'response_time_ms': responseTimeMs,
    });
  }

  AnswersCompanion copyWith(
      {Value<int>? id,
      Value<int>? sessionId,
      Value<int>? operandA,
      Value<int>? operandB,
      Value<int>? correctAnswer,
      Value<int>? givenAnswer,
      Value<bool>? isCorrect,
      Value<DateTime>? askedAt,
      Value<DateTime>? answeredAt,
      Value<int>? responseTimeMs}) {
    return AnswersCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      operandA: operandA ?? this.operandA,
      operandB: operandB ?? this.operandB,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      givenAnswer: givenAnswer ?? this.givenAnswer,
      isCorrect: isCorrect ?? this.isCorrect,
      askedAt: askedAt ?? this.askedAt,
      answeredAt: answeredAt ?? this.answeredAt,
      responseTimeMs: responseTimeMs ?? this.responseTimeMs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (operandA.present) {
      map['operand_a'] = Variable<int>(operandA.value);
    }
    if (operandB.present) {
      map['operand_b'] = Variable<int>(operandB.value);
    }
    if (correctAnswer.present) {
      map['correct_answer'] = Variable<int>(correctAnswer.value);
    }
    if (givenAnswer.present) {
      map['given_answer'] = Variable<int>(givenAnswer.value);
    }
    if (isCorrect.present) {
      map['is_correct'] = Variable<bool>(isCorrect.value);
    }
    if (askedAt.present) {
      map['asked_at'] = Variable<DateTime>(askedAt.value);
    }
    if (answeredAt.present) {
      map['answered_at'] = Variable<DateTime>(answeredAt.value);
    }
    if (responseTimeMs.present) {
      map['response_time_ms'] = Variable<int>(responseTimeMs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnswersCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('operandA: $operandA, ')
          ..write('operandB: $operandB, ')
          ..write('correctAnswer: $correctAnswer, ')
          ..write('givenAnswer: $givenAnswer, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('askedAt: $askedAt, ')
          ..write('answeredAt: $answeredAt, ')
          ..write('responseTimeMs: $responseTimeMs')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $AnswersTable answers = $AnswersTable(this);
  late final SessionDao sessionDao = SessionDao(this as AppDatabase);
  late final AnswerDao answerDao = AnswerDao(this as AppDatabase);
  late final StatsDao statsDao = StatsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [sessions, answers];
}

typedef $$SessionsTableCreateCompanionBuilder = SessionsCompanion Function({
  Value<int> id,
  Value<int> profileId,
  required DateTime startedAt,
  Value<DateTime?> finishedAt,
  required int numQuestions,
});
typedef $$SessionsTableUpdateCompanionBuilder = SessionsCompanion Function({
  Value<int> id,
  Value<int> profileId,
  Value<DateTime> startedAt,
  Value<DateTime?> finishedAt,
  Value<int> numQuestions,
});

final class $$SessionsTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTable, Session> {
  $$SessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AnswersTable, List<Answer>> _answersRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.answers,
          aliasName:
              $_aliasNameGenerator(db.sessions.id, db.answers.sessionId));

  $$AnswersTableProcessedTableManager get answersRefs {
    final manager = $$AnswersTableTableManager($_db, $_db.answers)
        .filter((f) => f.sessionId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_answersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$SessionsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get profileId => $state.composableBuilder(
      column: $state.table.profileId,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get startedAt => $state.composableBuilder(
      column: $state.table.startedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get finishedAt => $state.composableBuilder(
      column: $state.table.finishedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get numQuestions => $state.composableBuilder(
      column: $state.table.numQuestions,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ComposableFilter answersRefs(
      ComposableFilter Function($$AnswersTableFilterComposer f) f) {
    final $$AnswersTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $state.db.answers,
        getReferencedColumn: (t) => t.sessionId,
        builder: (joinBuilder, parentComposers) => $$AnswersTableFilterComposer(
            ComposerState(
                $state.db, $state.db.answers, joinBuilder, parentComposers)));
    return f(composer);
  }
}

class $$SessionsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get profileId => $state.composableBuilder(
      column: $state.table.profileId,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get startedAt => $state.composableBuilder(
      column: $state.table.startedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get finishedAt => $state.composableBuilder(
      column: $state.table.finishedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get numQuestions => $state.composableBuilder(
      column: $state.table.numQuestions,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

class $$SessionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SessionsTable,
    Session,
    $$SessionsTableFilterComposer,
    $$SessionsTableOrderingComposer,
    $$SessionsTableCreateCompanionBuilder,
    $$SessionsTableUpdateCompanionBuilder,
    (Session, $$SessionsTableReferences),
    Session,
    PrefetchHooks Function({bool answersRefs})> {
  $$SessionsTableTableManager(_$AppDatabase db, $SessionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$SessionsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$SessionsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> profileId = const Value.absent(),
            Value<DateTime> startedAt = const Value.absent(),
            Value<DateTime?> finishedAt = const Value.absent(),
            Value<int> numQuestions = const Value.absent(),
          }) =>
              SessionsCompanion(
            id: id,
            profileId: profileId,
            startedAt: startedAt,
            finishedAt: finishedAt,
            numQuestions: numQuestions,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> profileId = const Value.absent(),
            required DateTime startedAt,
            Value<DateTime?> finishedAt = const Value.absent(),
            required int numQuestions,
          }) =>
              SessionsCompanion.insert(
            id: id,
            profileId: profileId,
            startedAt: startedAt,
            finishedAt: finishedAt,
            numQuestions: numQuestions,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$SessionsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({answersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (answersRefs) db.answers],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (answersRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$SessionsTableReferences._answersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SessionsTableReferences(db, table, p0)
                                .answersRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.sessionId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$SessionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SessionsTable,
    Session,
    $$SessionsTableFilterComposer,
    $$SessionsTableOrderingComposer,
    $$SessionsTableCreateCompanionBuilder,
    $$SessionsTableUpdateCompanionBuilder,
    (Session, $$SessionsTableReferences),
    Session,
    PrefetchHooks Function({bool answersRefs})>;
typedef $$AnswersTableCreateCompanionBuilder = AnswersCompanion Function({
  Value<int> id,
  required int sessionId,
  required int operandA,
  required int operandB,
  required int correctAnswer,
  required int givenAnswer,
  required bool isCorrect,
  required DateTime askedAt,
  required DateTime answeredAt,
  required int responseTimeMs,
});
typedef $$AnswersTableUpdateCompanionBuilder = AnswersCompanion Function({
  Value<int> id,
  Value<int> sessionId,
  Value<int> operandA,
  Value<int> operandB,
  Value<int> correctAnswer,
  Value<int> givenAnswer,
  Value<bool> isCorrect,
  Value<DateTime> askedAt,
  Value<DateTime> answeredAt,
  Value<int> responseTimeMs,
});

final class $$AnswersTableReferences
    extends BaseReferences<_$AppDatabase, $AnswersTable, Answer> {
  $$AnswersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SessionsTable _sessionIdTable(_$AppDatabase db) => db.sessions
      .createAlias($_aliasNameGenerator(db.answers.sessionId, db.sessions.id));

  $$SessionsTableProcessedTableManager? get sessionId {
    if ($_item.sessionId == null) return null;
    final manager = $$SessionsTableTableManager($_db, $_db.sessions)
        .filter((f) => f.id($_item.sessionId!));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AnswersTableFilterComposer
    extends FilterComposer<_$AppDatabase, $AnswersTable> {
  $$AnswersTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get operandA => $state.composableBuilder(
      column: $state.table.operandA,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get operandB => $state.composableBuilder(
      column: $state.table.operandB,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get correctAnswer => $state.composableBuilder(
      column: $state.table.correctAnswer,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get givenAnswer => $state.composableBuilder(
      column: $state.table.givenAnswer,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<bool> get isCorrect => $state.composableBuilder(
      column: $state.table.isCorrect,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get askedAt => $state.composableBuilder(
      column: $state.table.askedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get answeredAt => $state.composableBuilder(
      column: $state.table.answeredAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get responseTimeMs => $state.composableBuilder(
      column: $state.table.responseTimeMs,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $state.db.sessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$SessionsTableFilterComposer(ComposerState(
                $state.db, $state.db.sessions, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$AnswersTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $AnswersTable> {
  $$AnswersTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get operandA => $state.composableBuilder(
      column: $state.table.operandA,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get operandB => $state.composableBuilder(
      column: $state.table.operandB,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get correctAnswer => $state.composableBuilder(
      column: $state.table.correctAnswer,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get givenAnswer => $state.composableBuilder(
      column: $state.table.givenAnswer,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<bool> get isCorrect => $state.composableBuilder(
      column: $state.table.isCorrect,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get askedAt => $state.composableBuilder(
      column: $state.table.askedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get answeredAt => $state.composableBuilder(
      column: $state.table.answeredAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get responseTimeMs => $state.composableBuilder(
      column: $state.table.responseTimeMs,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $state.db.sessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$SessionsTableOrderingComposer(ComposerState(
                $state.db, $state.db.sessions, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$AnswersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AnswersTable,
    Answer,
    $$AnswersTableFilterComposer,
    $$AnswersTableOrderingComposer,
    $$AnswersTableCreateCompanionBuilder,
    $$AnswersTableUpdateCompanionBuilder,
    (Answer, $$AnswersTableReferences),
    Answer,
    PrefetchHooks Function({bool sessionId})> {
  $$AnswersTableTableManager(_$AppDatabase db, $AnswersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$AnswersTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$AnswersTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> sessionId = const Value.absent(),
            Value<int> operandA = const Value.absent(),
            Value<int> operandB = const Value.absent(),
            Value<int> correctAnswer = const Value.absent(),
            Value<int> givenAnswer = const Value.absent(),
            Value<bool> isCorrect = const Value.absent(),
            Value<DateTime> askedAt = const Value.absent(),
            Value<DateTime> answeredAt = const Value.absent(),
            Value<int> responseTimeMs = const Value.absent(),
          }) =>
              AnswersCompanion(
            id: id,
            sessionId: sessionId,
            operandA: operandA,
            operandB: operandB,
            correctAnswer: correctAnswer,
            givenAnswer: givenAnswer,
            isCorrect: isCorrect,
            askedAt: askedAt,
            answeredAt: answeredAt,
            responseTimeMs: responseTimeMs,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int sessionId,
            required int operandA,
            required int operandB,
            required int correctAnswer,
            required int givenAnswer,
            required bool isCorrect,
            required DateTime askedAt,
            required DateTime answeredAt,
            required int responseTimeMs,
          }) =>
              AnswersCompanion.insert(
            id: id,
            sessionId: sessionId,
            operandA: operandA,
            operandB: operandB,
            correctAnswer: correctAnswer,
            givenAnswer: givenAnswer,
            isCorrect: isCorrect,
            askedAt: askedAt,
            answeredAt: answeredAt,
            responseTimeMs: responseTimeMs,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$AnswersTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (sessionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sessionId,
                    referencedTable:
                        $$AnswersTableReferences._sessionIdTable(db),
                    referencedColumn:
                        $$AnswersTableReferences._sessionIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$AnswersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AnswersTable,
    Answer,
    $$AnswersTableFilterComposer,
    $$AnswersTableOrderingComposer,
    $$AnswersTableCreateCompanionBuilder,
    $$AnswersTableUpdateCompanionBuilder,
    (Answer, $$AnswersTableReferences),
    Answer,
    PrefetchHooks Function({bool sessionId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$AnswersTableTableManager get answers =>
      $$AnswersTableTableManager(_db, _db.answers);
}
