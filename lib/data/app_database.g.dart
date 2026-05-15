// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TrainingSessionsTable extends TrainingSessions
    with TableInfo<$TrainingSessionsTable, TrainingSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrainingSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _trainingTypeMeta = const VerificationMeta(
    'trainingType',
  );
  @override
  late final GeneratedColumn<String> trainingType = GeneratedColumn<String>(
    'training_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
    'template_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('draft'),
  );
  static const VerificationMeta _answersJsonMeta = const VerificationMeta(
    'answersJson',
  );
  @override
  late final GeneratedColumn<String> answersJson = GeneratedColumn<String>(
    'answers_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _selfReviewJsonMeta = const VerificationMeta(
    'selfReviewJson',
  );
  @override
  late final GeneratedColumn<String> selfReviewJson = GeneratedColumn<String>(
    'self_review_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _aiFeedbackJsonMeta = const VerificationMeta(
    'aiFeedbackJson',
  );
  @override
  late final GeneratedColumn<String> aiFeedbackJson = GeneratedColumn<String>(
    'ai_feedback_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _nextSuggestionMeta = const VerificationMeta(
    'nextSuggestion',
  );
  @override
  late final GeneratedColumn<String> nextSuggestion = GeneratedColumn<String>(
    'next_suggestion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _submittedAtMeta = const VerificationMeta(
    'submittedAt',
  );
  @override
  late final GeneratedColumn<DateTime> submittedAt = GeneratedColumn<DateTime>(
    'submitted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    trainingType,
    mode,
    templateId,
    status,
    answersJson,
    selfReviewJson,
    aiFeedbackJson,
    nextSuggestion,
    createdAt,
    submittedAt,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'training_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrainingSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('training_type')) {
      context.handle(
        _trainingTypeMeta,
        trainingType.isAcceptableOrUnknown(
          data['training_type']!,
          _trainingTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trainingTypeMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    } else if (isInserting) {
      context.missing(_templateIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('answers_json')) {
      context.handle(
        _answersJsonMeta,
        answersJson.isAcceptableOrUnknown(
          data['answers_json']!,
          _answersJsonMeta,
        ),
      );
    }
    if (data.containsKey('self_review_json')) {
      context.handle(
        _selfReviewJsonMeta,
        selfReviewJson.isAcceptableOrUnknown(
          data['self_review_json']!,
          _selfReviewJsonMeta,
        ),
      );
    }
    if (data.containsKey('ai_feedback_json')) {
      context.handle(
        _aiFeedbackJsonMeta,
        aiFeedbackJson.isAcceptableOrUnknown(
          data['ai_feedback_json']!,
          _aiFeedbackJsonMeta,
        ),
      );
    }
    if (data.containsKey('next_suggestion')) {
      context.handle(
        _nextSuggestionMeta,
        nextSuggestion.isAcceptableOrUnknown(
          data['next_suggestion']!,
          _nextSuggestionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('submitted_at')) {
      context.handle(
        _submittedAtMeta,
        submittedAt.isAcceptableOrUnknown(
          data['submitted_at']!,
          _submittedAtMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrainingSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrainingSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      trainingType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}training_type'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      answersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answers_json'],
      )!,
      selfReviewJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}self_review_json'],
      )!,
      aiFeedbackJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ai_feedback_json'],
      )!,
      nextSuggestion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_suggestion'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      submittedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}submitted_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $TrainingSessionsTable createAlias(String alias) {
    return $TrainingSessionsTable(attachedDatabase, alias);
  }
}

class TrainingSession extends DataClass implements Insertable<TrainingSession> {
  final int id;
  final String trainingType;
  final String mode;
  final String templateId;
  final String status;
  final String answersJson;
  final String selfReviewJson;
  final String aiFeedbackJson;
  final String nextSuggestion;
  final DateTime createdAt;
  final DateTime? submittedAt;
  final DateTime? completedAt;
  const TrainingSession({
    required this.id,
    required this.trainingType,
    required this.mode,
    required this.templateId,
    required this.status,
    required this.answersJson,
    required this.selfReviewJson,
    required this.aiFeedbackJson,
    required this.nextSuggestion,
    required this.createdAt,
    this.submittedAt,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['training_type'] = Variable<String>(trainingType);
    map['mode'] = Variable<String>(mode);
    map['template_id'] = Variable<String>(templateId);
    map['status'] = Variable<String>(status);
    map['answers_json'] = Variable<String>(answersJson);
    map['self_review_json'] = Variable<String>(selfReviewJson);
    map['ai_feedback_json'] = Variable<String>(aiFeedbackJson);
    map['next_suggestion'] = Variable<String>(nextSuggestion);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || submittedAt != null) {
      map['submitted_at'] = Variable<DateTime>(submittedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  TrainingSessionsCompanion toCompanion(bool nullToAbsent) {
    return TrainingSessionsCompanion(
      id: Value(id),
      trainingType: Value(trainingType),
      mode: Value(mode),
      templateId: Value(templateId),
      status: Value(status),
      answersJson: Value(answersJson),
      selfReviewJson: Value(selfReviewJson),
      aiFeedbackJson: Value(aiFeedbackJson),
      nextSuggestion: Value(nextSuggestion),
      createdAt: Value(createdAt),
      submittedAt: submittedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(submittedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory TrainingSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrainingSession(
      id: serializer.fromJson<int>(json['id']),
      trainingType: serializer.fromJson<String>(json['trainingType']),
      mode: serializer.fromJson<String>(json['mode']),
      templateId: serializer.fromJson<String>(json['templateId']),
      status: serializer.fromJson<String>(json['status']),
      answersJson: serializer.fromJson<String>(json['answersJson']),
      selfReviewJson: serializer.fromJson<String>(json['selfReviewJson']),
      aiFeedbackJson: serializer.fromJson<String>(json['aiFeedbackJson']),
      nextSuggestion: serializer.fromJson<String>(json['nextSuggestion']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      submittedAt: serializer.fromJson<DateTime?>(json['submittedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'trainingType': serializer.toJson<String>(trainingType),
      'mode': serializer.toJson<String>(mode),
      'templateId': serializer.toJson<String>(templateId),
      'status': serializer.toJson<String>(status),
      'answersJson': serializer.toJson<String>(answersJson),
      'selfReviewJson': serializer.toJson<String>(selfReviewJson),
      'aiFeedbackJson': serializer.toJson<String>(aiFeedbackJson),
      'nextSuggestion': serializer.toJson<String>(nextSuggestion),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'submittedAt': serializer.toJson<DateTime?>(submittedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  TrainingSession copyWith({
    int? id,
    String? trainingType,
    String? mode,
    String? templateId,
    String? status,
    String? answersJson,
    String? selfReviewJson,
    String? aiFeedbackJson,
    String? nextSuggestion,
    DateTime? createdAt,
    Value<DateTime?> submittedAt = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
  }) => TrainingSession(
    id: id ?? this.id,
    trainingType: trainingType ?? this.trainingType,
    mode: mode ?? this.mode,
    templateId: templateId ?? this.templateId,
    status: status ?? this.status,
    answersJson: answersJson ?? this.answersJson,
    selfReviewJson: selfReviewJson ?? this.selfReviewJson,
    aiFeedbackJson: aiFeedbackJson ?? this.aiFeedbackJson,
    nextSuggestion: nextSuggestion ?? this.nextSuggestion,
    createdAt: createdAt ?? this.createdAt,
    submittedAt: submittedAt.present ? submittedAt.value : this.submittedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  TrainingSession copyWithCompanion(TrainingSessionsCompanion data) {
    return TrainingSession(
      id: data.id.present ? data.id.value : this.id,
      trainingType: data.trainingType.present
          ? data.trainingType.value
          : this.trainingType,
      mode: data.mode.present ? data.mode.value : this.mode,
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      status: data.status.present ? data.status.value : this.status,
      answersJson: data.answersJson.present
          ? data.answersJson.value
          : this.answersJson,
      selfReviewJson: data.selfReviewJson.present
          ? data.selfReviewJson.value
          : this.selfReviewJson,
      aiFeedbackJson: data.aiFeedbackJson.present
          ? data.aiFeedbackJson.value
          : this.aiFeedbackJson,
      nextSuggestion: data.nextSuggestion.present
          ? data.nextSuggestion.value
          : this.nextSuggestion,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      submittedAt: data.submittedAt.present
          ? data.submittedAt.value
          : this.submittedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrainingSession(')
          ..write('id: $id, ')
          ..write('trainingType: $trainingType, ')
          ..write('mode: $mode, ')
          ..write('templateId: $templateId, ')
          ..write('status: $status, ')
          ..write('answersJson: $answersJson, ')
          ..write('selfReviewJson: $selfReviewJson, ')
          ..write('aiFeedbackJson: $aiFeedbackJson, ')
          ..write('nextSuggestion: $nextSuggestion, ')
          ..write('createdAt: $createdAt, ')
          ..write('submittedAt: $submittedAt, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    trainingType,
    mode,
    templateId,
    status,
    answersJson,
    selfReviewJson,
    aiFeedbackJson,
    nextSuggestion,
    createdAt,
    submittedAt,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrainingSession &&
          other.id == this.id &&
          other.trainingType == this.trainingType &&
          other.mode == this.mode &&
          other.templateId == this.templateId &&
          other.status == this.status &&
          other.answersJson == this.answersJson &&
          other.selfReviewJson == this.selfReviewJson &&
          other.aiFeedbackJson == this.aiFeedbackJson &&
          other.nextSuggestion == this.nextSuggestion &&
          other.createdAt == this.createdAt &&
          other.submittedAt == this.submittedAt &&
          other.completedAt == this.completedAt);
}

class TrainingSessionsCompanion extends UpdateCompanion<TrainingSession> {
  final Value<int> id;
  final Value<String> trainingType;
  final Value<String> mode;
  final Value<String> templateId;
  final Value<String> status;
  final Value<String> answersJson;
  final Value<String> selfReviewJson;
  final Value<String> aiFeedbackJson;
  final Value<String> nextSuggestion;
  final Value<DateTime> createdAt;
  final Value<DateTime?> submittedAt;
  final Value<DateTime?> completedAt;
  const TrainingSessionsCompanion({
    this.id = const Value.absent(),
    this.trainingType = const Value.absent(),
    this.mode = const Value.absent(),
    this.templateId = const Value.absent(),
    this.status = const Value.absent(),
    this.answersJson = const Value.absent(),
    this.selfReviewJson = const Value.absent(),
    this.aiFeedbackJson = const Value.absent(),
    this.nextSuggestion = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.submittedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  TrainingSessionsCompanion.insert({
    this.id = const Value.absent(),
    required String trainingType,
    required String mode,
    required String templateId,
    this.status = const Value.absent(),
    this.answersJson = const Value.absent(),
    this.selfReviewJson = const Value.absent(),
    this.aiFeedbackJson = const Value.absent(),
    this.nextSuggestion = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.submittedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
  }) : trainingType = Value(trainingType),
       mode = Value(mode),
       templateId = Value(templateId);
  static Insertable<TrainingSession> custom({
    Expression<int>? id,
    Expression<String>? trainingType,
    Expression<String>? mode,
    Expression<String>? templateId,
    Expression<String>? status,
    Expression<String>? answersJson,
    Expression<String>? selfReviewJson,
    Expression<String>? aiFeedbackJson,
    Expression<String>? nextSuggestion,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? submittedAt,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (trainingType != null) 'training_type': trainingType,
      if (mode != null) 'mode': mode,
      if (templateId != null) 'template_id': templateId,
      if (status != null) 'status': status,
      if (answersJson != null) 'answers_json': answersJson,
      if (selfReviewJson != null) 'self_review_json': selfReviewJson,
      if (aiFeedbackJson != null) 'ai_feedback_json': aiFeedbackJson,
      if (nextSuggestion != null) 'next_suggestion': nextSuggestion,
      if (createdAt != null) 'created_at': createdAt,
      if (submittedAt != null) 'submitted_at': submittedAt,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  TrainingSessionsCompanion copyWith({
    Value<int>? id,
    Value<String>? trainingType,
    Value<String>? mode,
    Value<String>? templateId,
    Value<String>? status,
    Value<String>? answersJson,
    Value<String>? selfReviewJson,
    Value<String>? aiFeedbackJson,
    Value<String>? nextSuggestion,
    Value<DateTime>? createdAt,
    Value<DateTime?>? submittedAt,
    Value<DateTime?>? completedAt,
  }) {
    return TrainingSessionsCompanion(
      id: id ?? this.id,
      trainingType: trainingType ?? this.trainingType,
      mode: mode ?? this.mode,
      templateId: templateId ?? this.templateId,
      status: status ?? this.status,
      answersJson: answersJson ?? this.answersJson,
      selfReviewJson: selfReviewJson ?? this.selfReviewJson,
      aiFeedbackJson: aiFeedbackJson ?? this.aiFeedbackJson,
      nextSuggestion: nextSuggestion ?? this.nextSuggestion,
      createdAt: createdAt ?? this.createdAt,
      submittedAt: submittedAt ?? this.submittedAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (trainingType.present) {
      map['training_type'] = Variable<String>(trainingType.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (answersJson.present) {
      map['answers_json'] = Variable<String>(answersJson.value);
    }
    if (selfReviewJson.present) {
      map['self_review_json'] = Variable<String>(selfReviewJson.value);
    }
    if (aiFeedbackJson.present) {
      map['ai_feedback_json'] = Variable<String>(aiFeedbackJson.value);
    }
    if (nextSuggestion.present) {
      map['next_suggestion'] = Variable<String>(nextSuggestion.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (submittedAt.present) {
      map['submitted_at'] = Variable<DateTime>(submittedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrainingSessionsCompanion(')
          ..write('id: $id, ')
          ..write('trainingType: $trainingType, ')
          ..write('mode: $mode, ')
          ..write('templateId: $templateId, ')
          ..write('status: $status, ')
          ..write('answersJson: $answersJson, ')
          ..write('selfReviewJson: $selfReviewJson, ')
          ..write('aiFeedbackJson: $aiFeedbackJson, ')
          ..write('nextSuggestion: $nextSuggestion, ')
          ..write('createdAt: $createdAt, ')
          ..write('submittedAt: $submittedAt, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

class $ErrorRecordsTable extends ErrorRecords
    with TableInfo<$ErrorRecordsTable, ErrorRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ErrorRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES training_sessions (id)',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _trainingTypeMeta = const VerificationMeta(
    'trainingType',
  );
  @override
  late final GeneratedColumn<String> trainingType = GeneratedColumn<String>(
    'training_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _errorTypeMeta = const VerificationMeta(
    'errorType',
  );
  @override
  late final GeneratedColumn<String> errorType = GeneratedColumn<String>(
    'error_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _triggerSceneMeta = const VerificationMeta(
    'triggerScene',
  );
  @override
  late final GeneratedColumn<String> triggerScene = GeneratedColumn<String>(
    'trigger_scene',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _thoughtAtTheTimeMeta = const VerificationMeta(
    'thoughtAtTheTime',
  );
  @override
  late final GeneratedColumn<String> thoughtAtTheTime = GeneratedColumn<String>(
    'thought_at_the_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _betterPracticeMeta = const VerificationMeta(
    'betterPractice',
  );
  @override
  late final GeneratedColumn<String> betterPractice = GeneratedColumn<String>(
    'better_practice',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextReminderMeta = const VerificationMeta(
    'nextReminder',
  );
  @override
  late final GeneratedColumn<String> nextReminder = GeneratedColumn<String>(
    'next_reminder',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repeatedMeta = const VerificationMeta(
    'repeated',
  );
  @override
  late final GeneratedColumn<bool> repeated = GeneratedColumn<bool>(
    'repeated',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("repeated" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _improvedMeta = const VerificationMeta(
    'improved',
  );
  @override
  late final GeneratedColumn<bool> improved = GeneratedColumn<bool>(
    'improved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("improved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    date,
    trainingType,
    title,
    description,
    errorType,
    triggerScene,
    thoughtAtTheTime,
    betterPractice,
    nextReminder,
    repeated,
    improved,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'error_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<ErrorRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    }
    if (data.containsKey('training_type')) {
      context.handle(
        _trainingTypeMeta,
        trainingType.isAcceptableOrUnknown(
          data['training_type']!,
          _trainingTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trainingTypeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('error_type')) {
      context.handle(
        _errorTypeMeta,
        errorType.isAcceptableOrUnknown(data['error_type']!, _errorTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_errorTypeMeta);
    }
    if (data.containsKey('trigger_scene')) {
      context.handle(
        _triggerSceneMeta,
        triggerScene.isAcceptableOrUnknown(
          data['trigger_scene']!,
          _triggerSceneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_triggerSceneMeta);
    }
    if (data.containsKey('thought_at_the_time')) {
      context.handle(
        _thoughtAtTheTimeMeta,
        thoughtAtTheTime.isAcceptableOrUnknown(
          data['thought_at_the_time']!,
          _thoughtAtTheTimeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_thoughtAtTheTimeMeta);
    }
    if (data.containsKey('better_practice')) {
      context.handle(
        _betterPracticeMeta,
        betterPractice.isAcceptableOrUnknown(
          data['better_practice']!,
          _betterPracticeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_betterPracticeMeta);
    }
    if (data.containsKey('next_reminder')) {
      context.handle(
        _nextReminderMeta,
        nextReminder.isAcceptableOrUnknown(
          data['next_reminder']!,
          _nextReminderMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextReminderMeta);
    }
    if (data.containsKey('repeated')) {
      context.handle(
        _repeatedMeta,
        repeated.isAcceptableOrUnknown(data['repeated']!, _repeatedMeta),
      );
    }
    if (data.containsKey('improved')) {
      context.handle(
        _improvedMeta,
        improved.isAcceptableOrUnknown(data['improved']!, _improvedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ErrorRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ErrorRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_id'],
      ),
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      trainingType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}training_type'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      errorType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_type'],
      )!,
      triggerScene: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trigger_scene'],
      )!,
      thoughtAtTheTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thought_at_the_time'],
      )!,
      betterPractice: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}better_practice'],
      )!,
      nextReminder: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_reminder'],
      )!,
      repeated: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}repeated'],
      )!,
      improved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}improved'],
      )!,
    );
  }

  @override
  $ErrorRecordsTable createAlias(String alias) {
    return $ErrorRecordsTable(attachedDatabase, alias);
  }
}

class ErrorRecord extends DataClass implements Insertable<ErrorRecord> {
  final int id;
  final int? sessionId;
  final DateTime date;
  final String trainingType;
  final String title;
  final String description;
  final String errorType;
  final String triggerScene;
  final String thoughtAtTheTime;
  final String betterPractice;
  final String nextReminder;
  final bool repeated;
  final bool improved;
  const ErrorRecord({
    required this.id,
    this.sessionId,
    required this.date,
    required this.trainingType,
    required this.title,
    required this.description,
    required this.errorType,
    required this.triggerScene,
    required this.thoughtAtTheTime,
    required this.betterPractice,
    required this.nextReminder,
    required this.repeated,
    required this.improved,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || sessionId != null) {
      map['session_id'] = Variable<int>(sessionId);
    }
    map['date'] = Variable<DateTime>(date);
    map['training_type'] = Variable<String>(trainingType);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['error_type'] = Variable<String>(errorType);
    map['trigger_scene'] = Variable<String>(triggerScene);
    map['thought_at_the_time'] = Variable<String>(thoughtAtTheTime);
    map['better_practice'] = Variable<String>(betterPractice);
    map['next_reminder'] = Variable<String>(nextReminder);
    map['repeated'] = Variable<bool>(repeated);
    map['improved'] = Variable<bool>(improved);
    return map;
  }

  ErrorRecordsCompanion toCompanion(bool nullToAbsent) {
    return ErrorRecordsCompanion(
      id: Value(id),
      sessionId: sessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(sessionId),
      date: Value(date),
      trainingType: Value(trainingType),
      title: Value(title),
      description: Value(description),
      errorType: Value(errorType),
      triggerScene: Value(triggerScene),
      thoughtAtTheTime: Value(thoughtAtTheTime),
      betterPractice: Value(betterPractice),
      nextReminder: Value(nextReminder),
      repeated: Value(repeated),
      improved: Value(improved),
    );
  }

  factory ErrorRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ErrorRecord(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<int?>(json['sessionId']),
      date: serializer.fromJson<DateTime>(json['date']),
      trainingType: serializer.fromJson<String>(json['trainingType']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      errorType: serializer.fromJson<String>(json['errorType']),
      triggerScene: serializer.fromJson<String>(json['triggerScene']),
      thoughtAtTheTime: serializer.fromJson<String>(json['thoughtAtTheTime']),
      betterPractice: serializer.fromJson<String>(json['betterPractice']),
      nextReminder: serializer.fromJson<String>(json['nextReminder']),
      repeated: serializer.fromJson<bool>(json['repeated']),
      improved: serializer.fromJson<bool>(json['improved']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<int?>(sessionId),
      'date': serializer.toJson<DateTime>(date),
      'trainingType': serializer.toJson<String>(trainingType),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'errorType': serializer.toJson<String>(errorType),
      'triggerScene': serializer.toJson<String>(triggerScene),
      'thoughtAtTheTime': serializer.toJson<String>(thoughtAtTheTime),
      'betterPractice': serializer.toJson<String>(betterPractice),
      'nextReminder': serializer.toJson<String>(nextReminder),
      'repeated': serializer.toJson<bool>(repeated),
      'improved': serializer.toJson<bool>(improved),
    };
  }

  ErrorRecord copyWith({
    int? id,
    Value<int?> sessionId = const Value.absent(),
    DateTime? date,
    String? trainingType,
    String? title,
    String? description,
    String? errorType,
    String? triggerScene,
    String? thoughtAtTheTime,
    String? betterPractice,
    String? nextReminder,
    bool? repeated,
    bool? improved,
  }) => ErrorRecord(
    id: id ?? this.id,
    sessionId: sessionId.present ? sessionId.value : this.sessionId,
    date: date ?? this.date,
    trainingType: trainingType ?? this.trainingType,
    title: title ?? this.title,
    description: description ?? this.description,
    errorType: errorType ?? this.errorType,
    triggerScene: triggerScene ?? this.triggerScene,
    thoughtAtTheTime: thoughtAtTheTime ?? this.thoughtAtTheTime,
    betterPractice: betterPractice ?? this.betterPractice,
    nextReminder: nextReminder ?? this.nextReminder,
    repeated: repeated ?? this.repeated,
    improved: improved ?? this.improved,
  );
  ErrorRecord copyWithCompanion(ErrorRecordsCompanion data) {
    return ErrorRecord(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      date: data.date.present ? data.date.value : this.date,
      trainingType: data.trainingType.present
          ? data.trainingType.value
          : this.trainingType,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      errorType: data.errorType.present ? data.errorType.value : this.errorType,
      triggerScene: data.triggerScene.present
          ? data.triggerScene.value
          : this.triggerScene,
      thoughtAtTheTime: data.thoughtAtTheTime.present
          ? data.thoughtAtTheTime.value
          : this.thoughtAtTheTime,
      betterPractice: data.betterPractice.present
          ? data.betterPractice.value
          : this.betterPractice,
      nextReminder: data.nextReminder.present
          ? data.nextReminder.value
          : this.nextReminder,
      repeated: data.repeated.present ? data.repeated.value : this.repeated,
      improved: data.improved.present ? data.improved.value : this.improved,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ErrorRecord(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('date: $date, ')
          ..write('trainingType: $trainingType, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('errorType: $errorType, ')
          ..write('triggerScene: $triggerScene, ')
          ..write('thoughtAtTheTime: $thoughtAtTheTime, ')
          ..write('betterPractice: $betterPractice, ')
          ..write('nextReminder: $nextReminder, ')
          ..write('repeated: $repeated, ')
          ..write('improved: $improved')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    date,
    trainingType,
    title,
    description,
    errorType,
    triggerScene,
    thoughtAtTheTime,
    betterPractice,
    nextReminder,
    repeated,
    improved,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ErrorRecord &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.date == this.date &&
          other.trainingType == this.trainingType &&
          other.title == this.title &&
          other.description == this.description &&
          other.errorType == this.errorType &&
          other.triggerScene == this.triggerScene &&
          other.thoughtAtTheTime == this.thoughtAtTheTime &&
          other.betterPractice == this.betterPractice &&
          other.nextReminder == this.nextReminder &&
          other.repeated == this.repeated &&
          other.improved == this.improved);
}

class ErrorRecordsCompanion extends UpdateCompanion<ErrorRecord> {
  final Value<int> id;
  final Value<int?> sessionId;
  final Value<DateTime> date;
  final Value<String> trainingType;
  final Value<String> title;
  final Value<String> description;
  final Value<String> errorType;
  final Value<String> triggerScene;
  final Value<String> thoughtAtTheTime;
  final Value<String> betterPractice;
  final Value<String> nextReminder;
  final Value<bool> repeated;
  final Value<bool> improved;
  const ErrorRecordsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.date = const Value.absent(),
    this.trainingType = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.errorType = const Value.absent(),
    this.triggerScene = const Value.absent(),
    this.thoughtAtTheTime = const Value.absent(),
    this.betterPractice = const Value.absent(),
    this.nextReminder = const Value.absent(),
    this.repeated = const Value.absent(),
    this.improved = const Value.absent(),
  });
  ErrorRecordsCompanion.insert({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.date = const Value.absent(),
    required String trainingType,
    required String title,
    required String description,
    required String errorType,
    required String triggerScene,
    required String thoughtAtTheTime,
    required String betterPractice,
    required String nextReminder,
    this.repeated = const Value.absent(),
    this.improved = const Value.absent(),
  }) : trainingType = Value(trainingType),
       title = Value(title),
       description = Value(description),
       errorType = Value(errorType),
       triggerScene = Value(triggerScene),
       thoughtAtTheTime = Value(thoughtAtTheTime),
       betterPractice = Value(betterPractice),
       nextReminder = Value(nextReminder);
  static Insertable<ErrorRecord> custom({
    Expression<int>? id,
    Expression<int>? sessionId,
    Expression<DateTime>? date,
    Expression<String>? trainingType,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? errorType,
    Expression<String>? triggerScene,
    Expression<String>? thoughtAtTheTime,
    Expression<String>? betterPractice,
    Expression<String>? nextReminder,
    Expression<bool>? repeated,
    Expression<bool>? improved,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (date != null) 'date': date,
      if (trainingType != null) 'training_type': trainingType,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (errorType != null) 'error_type': errorType,
      if (triggerScene != null) 'trigger_scene': triggerScene,
      if (thoughtAtTheTime != null) 'thought_at_the_time': thoughtAtTheTime,
      if (betterPractice != null) 'better_practice': betterPractice,
      if (nextReminder != null) 'next_reminder': nextReminder,
      if (repeated != null) 'repeated': repeated,
      if (improved != null) 'improved': improved,
    });
  }

  ErrorRecordsCompanion copyWith({
    Value<int>? id,
    Value<int?>? sessionId,
    Value<DateTime>? date,
    Value<String>? trainingType,
    Value<String>? title,
    Value<String>? description,
    Value<String>? errorType,
    Value<String>? triggerScene,
    Value<String>? thoughtAtTheTime,
    Value<String>? betterPractice,
    Value<String>? nextReminder,
    Value<bool>? repeated,
    Value<bool>? improved,
  }) {
    return ErrorRecordsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      date: date ?? this.date,
      trainingType: trainingType ?? this.trainingType,
      title: title ?? this.title,
      description: description ?? this.description,
      errorType: errorType ?? this.errorType,
      triggerScene: triggerScene ?? this.triggerScene,
      thoughtAtTheTime: thoughtAtTheTime ?? this.thoughtAtTheTime,
      betterPractice: betterPractice ?? this.betterPractice,
      nextReminder: nextReminder ?? this.nextReminder,
      repeated: repeated ?? this.repeated,
      improved: improved ?? this.improved,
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
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (trainingType.present) {
      map['training_type'] = Variable<String>(trainingType.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (errorType.present) {
      map['error_type'] = Variable<String>(errorType.value);
    }
    if (triggerScene.present) {
      map['trigger_scene'] = Variable<String>(triggerScene.value);
    }
    if (thoughtAtTheTime.present) {
      map['thought_at_the_time'] = Variable<String>(thoughtAtTheTime.value);
    }
    if (betterPractice.present) {
      map['better_practice'] = Variable<String>(betterPractice.value);
    }
    if (nextReminder.present) {
      map['next_reminder'] = Variable<String>(nextReminder.value);
    }
    if (repeated.present) {
      map['repeated'] = Variable<bool>(repeated.value);
    }
    if (improved.present) {
      map['improved'] = Variable<bool>(improved.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ErrorRecordsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('date: $date, ')
          ..write('trainingType: $trainingType, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('errorType: $errorType, ')
          ..write('triggerScene: $triggerScene, ')
          ..write('thoughtAtTheTime: $thoughtAtTheTime, ')
          ..write('betterPractice: $betterPractice, ')
          ..write('nextReminder: $nextReminder, ')
          ..write('repeated: $repeated, ')
          ..write('improved: $improved')
          ..write(')'))
        .toString();
  }
}

class $DailyReviewsTable extends DailyReviews
    with TableInfo<$DailyReviewsTable, DailyReview> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedTrainingMeta = const VerificationMeta(
    'completedTraining',
  );
  @override
  late final GeneratedColumn<String> completedTraining =
      GeneratedColumn<String>(
        'completed_training',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _outputsMeta = const VerificationMeta(
    'outputs',
  );
  @override
  late final GeneratedColumn<String> outputs = GeneratedColumn<String>(
    'outputs',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exposedErrorsMeta = const VerificationMeta(
    'exposedErrors',
  );
  @override
  late final GeneratedColumn<String> exposedErrors = GeneratedColumn<String>(
    'exposed_errors',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tomorrowFixMeta = const VerificationMeta(
    'tomorrowFix',
  );
  @override
  late final GeneratedColumn<String> tomorrowFix = GeneratedColumn<String>(
    'tomorrow_fix',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    completedTraining,
    outputs,
    exposedErrors,
    tomorrowFix,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_reviews';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyReview> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('completed_training')) {
      context.handle(
        _completedTrainingMeta,
        completedTraining.isAcceptableOrUnknown(
          data['completed_training']!,
          _completedTrainingMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedTrainingMeta);
    }
    if (data.containsKey('outputs')) {
      context.handle(
        _outputsMeta,
        outputs.isAcceptableOrUnknown(data['outputs']!, _outputsMeta),
      );
    } else if (isInserting) {
      context.missing(_outputsMeta);
    }
    if (data.containsKey('exposed_errors')) {
      context.handle(
        _exposedErrorsMeta,
        exposedErrors.isAcceptableOrUnknown(
          data['exposed_errors']!,
          _exposedErrorsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exposedErrorsMeta);
    }
    if (data.containsKey('tomorrow_fix')) {
      context.handle(
        _tomorrowFixMeta,
        tomorrowFix.isAcceptableOrUnknown(
          data['tomorrow_fix']!,
          _tomorrowFixMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tomorrowFixMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyReview map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyReview(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      completedTraining: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completed_training'],
      )!,
      outputs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outputs'],
      )!,
      exposedErrors: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exposed_errors'],
      )!,
      tomorrowFix: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tomorrow_fix'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DailyReviewsTable createAlias(String alias) {
    return $DailyReviewsTable(attachedDatabase, alias);
  }
}

class DailyReview extends DataClass implements Insertable<DailyReview> {
  final int id;
  final DateTime date;
  final String completedTraining;
  final String outputs;
  final String exposedErrors;
  final String tomorrowFix;
  final DateTime createdAt;
  const DailyReview({
    required this.id,
    required this.date,
    required this.completedTraining,
    required this.outputs,
    required this.exposedErrors,
    required this.tomorrowFix,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['completed_training'] = Variable<String>(completedTraining);
    map['outputs'] = Variable<String>(outputs);
    map['exposed_errors'] = Variable<String>(exposedErrors);
    map['tomorrow_fix'] = Variable<String>(tomorrowFix);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DailyReviewsCompanion toCompanion(bool nullToAbsent) {
    return DailyReviewsCompanion(
      id: Value(id),
      date: Value(date),
      completedTraining: Value(completedTraining),
      outputs: Value(outputs),
      exposedErrors: Value(exposedErrors),
      tomorrowFix: Value(tomorrowFix),
      createdAt: Value(createdAt),
    );
  }

  factory DailyReview.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyReview(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      completedTraining: serializer.fromJson<String>(json['completedTraining']),
      outputs: serializer.fromJson<String>(json['outputs']),
      exposedErrors: serializer.fromJson<String>(json['exposedErrors']),
      tomorrowFix: serializer.fromJson<String>(json['tomorrowFix']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'completedTraining': serializer.toJson<String>(completedTraining),
      'outputs': serializer.toJson<String>(outputs),
      'exposedErrors': serializer.toJson<String>(exposedErrors),
      'tomorrowFix': serializer.toJson<String>(tomorrowFix),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  DailyReview copyWith({
    int? id,
    DateTime? date,
    String? completedTraining,
    String? outputs,
    String? exposedErrors,
    String? tomorrowFix,
    DateTime? createdAt,
  }) => DailyReview(
    id: id ?? this.id,
    date: date ?? this.date,
    completedTraining: completedTraining ?? this.completedTraining,
    outputs: outputs ?? this.outputs,
    exposedErrors: exposedErrors ?? this.exposedErrors,
    tomorrowFix: tomorrowFix ?? this.tomorrowFix,
    createdAt: createdAt ?? this.createdAt,
  );
  DailyReview copyWithCompanion(DailyReviewsCompanion data) {
    return DailyReview(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      completedTraining: data.completedTraining.present
          ? data.completedTraining.value
          : this.completedTraining,
      outputs: data.outputs.present ? data.outputs.value : this.outputs,
      exposedErrors: data.exposedErrors.present
          ? data.exposedErrors.value
          : this.exposedErrors,
      tomorrowFix: data.tomorrowFix.present
          ? data.tomorrowFix.value
          : this.tomorrowFix,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyReview(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('completedTraining: $completedTraining, ')
          ..write('outputs: $outputs, ')
          ..write('exposedErrors: $exposedErrors, ')
          ..write('tomorrowFix: $tomorrowFix, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    date,
    completedTraining,
    outputs,
    exposedErrors,
    tomorrowFix,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyReview &&
          other.id == this.id &&
          other.date == this.date &&
          other.completedTraining == this.completedTraining &&
          other.outputs == this.outputs &&
          other.exposedErrors == this.exposedErrors &&
          other.tomorrowFix == this.tomorrowFix &&
          other.createdAt == this.createdAt);
}

class DailyReviewsCompanion extends UpdateCompanion<DailyReview> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<String> completedTraining;
  final Value<String> outputs;
  final Value<String> exposedErrors;
  final Value<String> tomorrowFix;
  final Value<DateTime> createdAt;
  const DailyReviewsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.completedTraining = const Value.absent(),
    this.outputs = const Value.absent(),
    this.exposedErrors = const Value.absent(),
    this.tomorrowFix = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DailyReviewsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required String completedTraining,
    required String outputs,
    required String exposedErrors,
    required String tomorrowFix,
    this.createdAt = const Value.absent(),
  }) : date = Value(date),
       completedTraining = Value(completedTraining),
       outputs = Value(outputs),
       exposedErrors = Value(exposedErrors),
       tomorrowFix = Value(tomorrowFix);
  static Insertable<DailyReview> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<String>? completedTraining,
    Expression<String>? outputs,
    Expression<String>? exposedErrors,
    Expression<String>? tomorrowFix,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (completedTraining != null) 'completed_training': completedTraining,
      if (outputs != null) 'outputs': outputs,
      if (exposedErrors != null) 'exposed_errors': exposedErrors,
      if (tomorrowFix != null) 'tomorrow_fix': tomorrowFix,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DailyReviewsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<String>? completedTraining,
    Value<String>? outputs,
    Value<String>? exposedErrors,
    Value<String>? tomorrowFix,
    Value<DateTime>? createdAt,
  }) {
    return DailyReviewsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      completedTraining: completedTraining ?? this.completedTraining,
      outputs: outputs ?? this.outputs,
      exposedErrors: exposedErrors ?? this.exposedErrors,
      tomorrowFix: tomorrowFix ?? this.tomorrowFix,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (completedTraining.present) {
      map['completed_training'] = Variable<String>(completedTraining.value);
    }
    if (outputs.present) {
      map['outputs'] = Variable<String>(outputs.value);
    }
    if (exposedErrors.present) {
      map['exposed_errors'] = Variable<String>(exposedErrors.value);
    }
    if (tomorrowFix.present) {
      map['tomorrow_fix'] = Variable<String>(tomorrowFix.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyReviewsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('completedTraining: $completedTraining, ')
          ..write('outputs: $outputs, ')
          ..write('exposedErrors: $exposedErrors, ')
          ..write('tomorrowFix: $tomorrowFix, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $WeeklyReviewsTable extends WeeklyReviews
    with TableInfo<$WeeklyReviewsTable, WeeklyReview> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeeklyReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _weekStartMeta = const VerificationMeta(
    'weekStart',
  );
  @override
  late final GeneratedColumn<DateTime> weekStart = GeneratedColumn<DateTime>(
    'week_start',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trainingDaysMeta = const VerificationMeta(
    'trainingDays',
  );
  @override
  late final GeneratedColumn<int> trainingDays = GeneratedColumn<int>(
    'training_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _cognitiveCountMeta = const VerificationMeta(
    'cognitiveCount',
  );
  @override
  late final GeneratedColumn<int> cognitiveCount = GeneratedColumn<int>(
    'cognitive_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _communicationCountMeta =
      const VerificationMeta('communicationCount');
  @override
  late final GeneratedColumn<int> communicationCount = GeneratedColumn<int>(
    'communication_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _outputCountMeta = const VerificationMeta(
    'outputCount',
  );
  @override
  late final GeneratedColumn<int> outputCount = GeneratedColumn<int>(
    'output_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _errorCountMeta = const VerificationMeta(
    'errorCount',
  );
  @override
  late final GeneratedColumn<int> errorCount = GeneratedColumn<int>(
    'error_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _repeatedTop3JsonMeta = const VerificationMeta(
    'repeatedTop3Json',
  );
  @override
  late final GeneratedColumn<String> repeatedTop3Json = GeneratedColumn<String>(
    'repeated_top3_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _mostValuableTrainingMeta =
      const VerificationMeta('mostValuableTraining');
  @override
  late final GeneratedColumn<String> mostValuableTraining =
      GeneratedColumn<String>(
        'most_valuable_training',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _keepNextWeekMeta = const VerificationMeta(
    'keepNextWeek',
  );
  @override
  late final GeneratedColumn<String> keepNextWeek = GeneratedColumn<String>(
    'keep_next_week',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reduceNextWeekMeta = const VerificationMeta(
    'reduceNextWeek',
  );
  @override
  late final GeneratedColumn<String> reduceNextWeek = GeneratedColumn<String>(
    'reduce_next_week',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _focusNextWeekMeta = const VerificationMeta(
    'focusNextWeek',
  );
  @override
  late final GeneratedColumn<String> focusNextWeek = GeneratedColumn<String>(
    'focus_next_week',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    weekStart,
    trainingDays,
    cognitiveCount,
    communicationCount,
    outputCount,
    errorCount,
    repeatedTop3Json,
    mostValuableTraining,
    keepNextWeek,
    reduceNextWeek,
    focusNextWeek,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weekly_reviews';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeeklyReview> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('week_start')) {
      context.handle(
        _weekStartMeta,
        weekStart.isAcceptableOrUnknown(data['week_start']!, _weekStartMeta),
      );
    } else if (isInserting) {
      context.missing(_weekStartMeta);
    }
    if (data.containsKey('training_days')) {
      context.handle(
        _trainingDaysMeta,
        trainingDays.isAcceptableOrUnknown(
          data['training_days']!,
          _trainingDaysMeta,
        ),
      );
    }
    if (data.containsKey('cognitive_count')) {
      context.handle(
        _cognitiveCountMeta,
        cognitiveCount.isAcceptableOrUnknown(
          data['cognitive_count']!,
          _cognitiveCountMeta,
        ),
      );
    }
    if (data.containsKey('communication_count')) {
      context.handle(
        _communicationCountMeta,
        communicationCount.isAcceptableOrUnknown(
          data['communication_count']!,
          _communicationCountMeta,
        ),
      );
    }
    if (data.containsKey('output_count')) {
      context.handle(
        _outputCountMeta,
        outputCount.isAcceptableOrUnknown(
          data['output_count']!,
          _outputCountMeta,
        ),
      );
    }
    if (data.containsKey('error_count')) {
      context.handle(
        _errorCountMeta,
        errorCount.isAcceptableOrUnknown(data['error_count']!, _errorCountMeta),
      );
    }
    if (data.containsKey('repeated_top3_json')) {
      context.handle(
        _repeatedTop3JsonMeta,
        repeatedTop3Json.isAcceptableOrUnknown(
          data['repeated_top3_json']!,
          _repeatedTop3JsonMeta,
        ),
      );
    }
    if (data.containsKey('most_valuable_training')) {
      context.handle(
        _mostValuableTrainingMeta,
        mostValuableTraining.isAcceptableOrUnknown(
          data['most_valuable_training']!,
          _mostValuableTrainingMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mostValuableTrainingMeta);
    }
    if (data.containsKey('keep_next_week')) {
      context.handle(
        _keepNextWeekMeta,
        keepNextWeek.isAcceptableOrUnknown(
          data['keep_next_week']!,
          _keepNextWeekMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_keepNextWeekMeta);
    }
    if (data.containsKey('reduce_next_week')) {
      context.handle(
        _reduceNextWeekMeta,
        reduceNextWeek.isAcceptableOrUnknown(
          data['reduce_next_week']!,
          _reduceNextWeekMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_reduceNextWeekMeta);
    }
    if (data.containsKey('focus_next_week')) {
      context.handle(
        _focusNextWeekMeta,
        focusNextWeek.isAcceptableOrUnknown(
          data['focus_next_week']!,
          _focusNextWeekMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_focusNextWeekMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeeklyReview map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeeklyReview(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      weekStart: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}week_start'],
      )!,
      trainingDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}training_days'],
      )!,
      cognitiveCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cognitive_count'],
      )!,
      communicationCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}communication_count'],
      )!,
      outputCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}output_count'],
      )!,
      errorCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}error_count'],
      )!,
      repeatedTop3Json: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repeated_top3_json'],
      )!,
      mostValuableTraining: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}most_valuable_training'],
      )!,
      keepNextWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keep_next_week'],
      )!,
      reduceNextWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reduce_next_week'],
      )!,
      focusNextWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}focus_next_week'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $WeeklyReviewsTable createAlias(String alias) {
    return $WeeklyReviewsTable(attachedDatabase, alias);
  }
}

class WeeklyReview extends DataClass implements Insertable<WeeklyReview> {
  final int id;
  final DateTime weekStart;
  final int trainingDays;
  final int cognitiveCount;
  final int communicationCount;
  final int outputCount;
  final int errorCount;
  final String repeatedTop3Json;
  final String mostValuableTraining;
  final String keepNextWeek;
  final String reduceNextWeek;
  final String focusNextWeek;
  final DateTime createdAt;
  const WeeklyReview({
    required this.id,
    required this.weekStart,
    required this.trainingDays,
    required this.cognitiveCount,
    required this.communicationCount,
    required this.outputCount,
    required this.errorCount,
    required this.repeatedTop3Json,
    required this.mostValuableTraining,
    required this.keepNextWeek,
    required this.reduceNextWeek,
    required this.focusNextWeek,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['week_start'] = Variable<DateTime>(weekStart);
    map['training_days'] = Variable<int>(trainingDays);
    map['cognitive_count'] = Variable<int>(cognitiveCount);
    map['communication_count'] = Variable<int>(communicationCount);
    map['output_count'] = Variable<int>(outputCount);
    map['error_count'] = Variable<int>(errorCount);
    map['repeated_top3_json'] = Variable<String>(repeatedTop3Json);
    map['most_valuable_training'] = Variable<String>(mostValuableTraining);
    map['keep_next_week'] = Variable<String>(keepNextWeek);
    map['reduce_next_week'] = Variable<String>(reduceNextWeek);
    map['focus_next_week'] = Variable<String>(focusNextWeek);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  WeeklyReviewsCompanion toCompanion(bool nullToAbsent) {
    return WeeklyReviewsCompanion(
      id: Value(id),
      weekStart: Value(weekStart),
      trainingDays: Value(trainingDays),
      cognitiveCount: Value(cognitiveCount),
      communicationCount: Value(communicationCount),
      outputCount: Value(outputCount),
      errorCount: Value(errorCount),
      repeatedTop3Json: Value(repeatedTop3Json),
      mostValuableTraining: Value(mostValuableTraining),
      keepNextWeek: Value(keepNextWeek),
      reduceNextWeek: Value(reduceNextWeek),
      focusNextWeek: Value(focusNextWeek),
      createdAt: Value(createdAt),
    );
  }

  factory WeeklyReview.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeeklyReview(
      id: serializer.fromJson<int>(json['id']),
      weekStart: serializer.fromJson<DateTime>(json['weekStart']),
      trainingDays: serializer.fromJson<int>(json['trainingDays']),
      cognitiveCount: serializer.fromJson<int>(json['cognitiveCount']),
      communicationCount: serializer.fromJson<int>(json['communicationCount']),
      outputCount: serializer.fromJson<int>(json['outputCount']),
      errorCount: serializer.fromJson<int>(json['errorCount']),
      repeatedTop3Json: serializer.fromJson<String>(json['repeatedTop3Json']),
      mostValuableTraining: serializer.fromJson<String>(
        json['mostValuableTraining'],
      ),
      keepNextWeek: serializer.fromJson<String>(json['keepNextWeek']),
      reduceNextWeek: serializer.fromJson<String>(json['reduceNextWeek']),
      focusNextWeek: serializer.fromJson<String>(json['focusNextWeek']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'weekStart': serializer.toJson<DateTime>(weekStart),
      'trainingDays': serializer.toJson<int>(trainingDays),
      'cognitiveCount': serializer.toJson<int>(cognitiveCount),
      'communicationCount': serializer.toJson<int>(communicationCount),
      'outputCount': serializer.toJson<int>(outputCount),
      'errorCount': serializer.toJson<int>(errorCount),
      'repeatedTop3Json': serializer.toJson<String>(repeatedTop3Json),
      'mostValuableTraining': serializer.toJson<String>(mostValuableTraining),
      'keepNextWeek': serializer.toJson<String>(keepNextWeek),
      'reduceNextWeek': serializer.toJson<String>(reduceNextWeek),
      'focusNextWeek': serializer.toJson<String>(focusNextWeek),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  WeeklyReview copyWith({
    int? id,
    DateTime? weekStart,
    int? trainingDays,
    int? cognitiveCount,
    int? communicationCount,
    int? outputCount,
    int? errorCount,
    String? repeatedTop3Json,
    String? mostValuableTraining,
    String? keepNextWeek,
    String? reduceNextWeek,
    String? focusNextWeek,
    DateTime? createdAt,
  }) => WeeklyReview(
    id: id ?? this.id,
    weekStart: weekStart ?? this.weekStart,
    trainingDays: trainingDays ?? this.trainingDays,
    cognitiveCount: cognitiveCount ?? this.cognitiveCount,
    communicationCount: communicationCount ?? this.communicationCount,
    outputCount: outputCount ?? this.outputCount,
    errorCount: errorCount ?? this.errorCount,
    repeatedTop3Json: repeatedTop3Json ?? this.repeatedTop3Json,
    mostValuableTraining: mostValuableTraining ?? this.mostValuableTraining,
    keepNextWeek: keepNextWeek ?? this.keepNextWeek,
    reduceNextWeek: reduceNextWeek ?? this.reduceNextWeek,
    focusNextWeek: focusNextWeek ?? this.focusNextWeek,
    createdAt: createdAt ?? this.createdAt,
  );
  WeeklyReview copyWithCompanion(WeeklyReviewsCompanion data) {
    return WeeklyReview(
      id: data.id.present ? data.id.value : this.id,
      weekStart: data.weekStart.present ? data.weekStart.value : this.weekStart,
      trainingDays: data.trainingDays.present
          ? data.trainingDays.value
          : this.trainingDays,
      cognitiveCount: data.cognitiveCount.present
          ? data.cognitiveCount.value
          : this.cognitiveCount,
      communicationCount: data.communicationCount.present
          ? data.communicationCount.value
          : this.communicationCount,
      outputCount: data.outputCount.present
          ? data.outputCount.value
          : this.outputCount,
      errorCount: data.errorCount.present
          ? data.errorCount.value
          : this.errorCount,
      repeatedTop3Json: data.repeatedTop3Json.present
          ? data.repeatedTop3Json.value
          : this.repeatedTop3Json,
      mostValuableTraining: data.mostValuableTraining.present
          ? data.mostValuableTraining.value
          : this.mostValuableTraining,
      keepNextWeek: data.keepNextWeek.present
          ? data.keepNextWeek.value
          : this.keepNextWeek,
      reduceNextWeek: data.reduceNextWeek.present
          ? data.reduceNextWeek.value
          : this.reduceNextWeek,
      focusNextWeek: data.focusNextWeek.present
          ? data.focusNextWeek.value
          : this.focusNextWeek,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeeklyReview(')
          ..write('id: $id, ')
          ..write('weekStart: $weekStart, ')
          ..write('trainingDays: $trainingDays, ')
          ..write('cognitiveCount: $cognitiveCount, ')
          ..write('communicationCount: $communicationCount, ')
          ..write('outputCount: $outputCount, ')
          ..write('errorCount: $errorCount, ')
          ..write('repeatedTop3Json: $repeatedTop3Json, ')
          ..write('mostValuableTraining: $mostValuableTraining, ')
          ..write('keepNextWeek: $keepNextWeek, ')
          ..write('reduceNextWeek: $reduceNextWeek, ')
          ..write('focusNextWeek: $focusNextWeek, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    weekStart,
    trainingDays,
    cognitiveCount,
    communicationCount,
    outputCount,
    errorCount,
    repeatedTop3Json,
    mostValuableTraining,
    keepNextWeek,
    reduceNextWeek,
    focusNextWeek,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeeklyReview &&
          other.id == this.id &&
          other.weekStart == this.weekStart &&
          other.trainingDays == this.trainingDays &&
          other.cognitiveCount == this.cognitiveCount &&
          other.communicationCount == this.communicationCount &&
          other.outputCount == this.outputCount &&
          other.errorCount == this.errorCount &&
          other.repeatedTop3Json == this.repeatedTop3Json &&
          other.mostValuableTraining == this.mostValuableTraining &&
          other.keepNextWeek == this.keepNextWeek &&
          other.reduceNextWeek == this.reduceNextWeek &&
          other.focusNextWeek == this.focusNextWeek &&
          other.createdAt == this.createdAt);
}

class WeeklyReviewsCompanion extends UpdateCompanion<WeeklyReview> {
  final Value<int> id;
  final Value<DateTime> weekStart;
  final Value<int> trainingDays;
  final Value<int> cognitiveCount;
  final Value<int> communicationCount;
  final Value<int> outputCount;
  final Value<int> errorCount;
  final Value<String> repeatedTop3Json;
  final Value<String> mostValuableTraining;
  final Value<String> keepNextWeek;
  final Value<String> reduceNextWeek;
  final Value<String> focusNextWeek;
  final Value<DateTime> createdAt;
  const WeeklyReviewsCompanion({
    this.id = const Value.absent(),
    this.weekStart = const Value.absent(),
    this.trainingDays = const Value.absent(),
    this.cognitiveCount = const Value.absent(),
    this.communicationCount = const Value.absent(),
    this.outputCount = const Value.absent(),
    this.errorCount = const Value.absent(),
    this.repeatedTop3Json = const Value.absent(),
    this.mostValuableTraining = const Value.absent(),
    this.keepNextWeek = const Value.absent(),
    this.reduceNextWeek = const Value.absent(),
    this.focusNextWeek = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  WeeklyReviewsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime weekStart,
    this.trainingDays = const Value.absent(),
    this.cognitiveCount = const Value.absent(),
    this.communicationCount = const Value.absent(),
    this.outputCount = const Value.absent(),
    this.errorCount = const Value.absent(),
    this.repeatedTop3Json = const Value.absent(),
    required String mostValuableTraining,
    required String keepNextWeek,
    required String reduceNextWeek,
    required String focusNextWeek,
    this.createdAt = const Value.absent(),
  }) : weekStart = Value(weekStart),
       mostValuableTraining = Value(mostValuableTraining),
       keepNextWeek = Value(keepNextWeek),
       reduceNextWeek = Value(reduceNextWeek),
       focusNextWeek = Value(focusNextWeek);
  static Insertable<WeeklyReview> custom({
    Expression<int>? id,
    Expression<DateTime>? weekStart,
    Expression<int>? trainingDays,
    Expression<int>? cognitiveCount,
    Expression<int>? communicationCount,
    Expression<int>? outputCount,
    Expression<int>? errorCount,
    Expression<String>? repeatedTop3Json,
    Expression<String>? mostValuableTraining,
    Expression<String>? keepNextWeek,
    Expression<String>? reduceNextWeek,
    Expression<String>? focusNextWeek,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (weekStart != null) 'week_start': weekStart,
      if (trainingDays != null) 'training_days': trainingDays,
      if (cognitiveCount != null) 'cognitive_count': cognitiveCount,
      if (communicationCount != null) 'communication_count': communicationCount,
      if (outputCount != null) 'output_count': outputCount,
      if (errorCount != null) 'error_count': errorCount,
      if (repeatedTop3Json != null) 'repeated_top3_json': repeatedTop3Json,
      if (mostValuableTraining != null)
        'most_valuable_training': mostValuableTraining,
      if (keepNextWeek != null) 'keep_next_week': keepNextWeek,
      if (reduceNextWeek != null) 'reduce_next_week': reduceNextWeek,
      if (focusNextWeek != null) 'focus_next_week': focusNextWeek,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  WeeklyReviewsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? weekStart,
    Value<int>? trainingDays,
    Value<int>? cognitiveCount,
    Value<int>? communicationCount,
    Value<int>? outputCount,
    Value<int>? errorCount,
    Value<String>? repeatedTop3Json,
    Value<String>? mostValuableTraining,
    Value<String>? keepNextWeek,
    Value<String>? reduceNextWeek,
    Value<String>? focusNextWeek,
    Value<DateTime>? createdAt,
  }) {
    return WeeklyReviewsCompanion(
      id: id ?? this.id,
      weekStart: weekStart ?? this.weekStart,
      trainingDays: trainingDays ?? this.trainingDays,
      cognitiveCount: cognitiveCount ?? this.cognitiveCount,
      communicationCount: communicationCount ?? this.communicationCount,
      outputCount: outputCount ?? this.outputCount,
      errorCount: errorCount ?? this.errorCount,
      repeatedTop3Json: repeatedTop3Json ?? this.repeatedTop3Json,
      mostValuableTraining: mostValuableTraining ?? this.mostValuableTraining,
      keepNextWeek: keepNextWeek ?? this.keepNextWeek,
      reduceNextWeek: reduceNextWeek ?? this.reduceNextWeek,
      focusNextWeek: focusNextWeek ?? this.focusNextWeek,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (weekStart.present) {
      map['week_start'] = Variable<DateTime>(weekStart.value);
    }
    if (trainingDays.present) {
      map['training_days'] = Variable<int>(trainingDays.value);
    }
    if (cognitiveCount.present) {
      map['cognitive_count'] = Variable<int>(cognitiveCount.value);
    }
    if (communicationCount.present) {
      map['communication_count'] = Variable<int>(communicationCount.value);
    }
    if (outputCount.present) {
      map['output_count'] = Variable<int>(outputCount.value);
    }
    if (errorCount.present) {
      map['error_count'] = Variable<int>(errorCount.value);
    }
    if (repeatedTop3Json.present) {
      map['repeated_top3_json'] = Variable<String>(repeatedTop3Json.value);
    }
    if (mostValuableTraining.present) {
      map['most_valuable_training'] = Variable<String>(
        mostValuableTraining.value,
      );
    }
    if (keepNextWeek.present) {
      map['keep_next_week'] = Variable<String>(keepNextWeek.value);
    }
    if (reduceNextWeek.present) {
      map['reduce_next_week'] = Variable<String>(reduceNextWeek.value);
    }
    if (focusNextWeek.present) {
      map['focus_next_week'] = Variable<String>(focusNextWeek.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeeklyReviewsCompanion(')
          ..write('id: $id, ')
          ..write('weekStart: $weekStart, ')
          ..write('trainingDays: $trainingDays, ')
          ..write('cognitiveCount: $cognitiveCount, ')
          ..write('communicationCount: $communicationCount, ')
          ..write('outputCount: $outputCount, ')
          ..write('errorCount: $errorCount, ')
          ..write('repeatedTop3Json: $repeatedTop3Json, ')
          ..write('mostValuableTraining: $mostValuableTraining, ')
          ..write('keepNextWeek: $keepNextWeek, ')
          ..write('reduceNextWeek: $reduceNextWeek, ')
          ..write('focusNextWeek: $focusNextWeek, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ChatConversationsTable extends ChatConversations
    with TableInfo<$ChatConversationsTable, ChatConversation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatConversationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _pinnedContextJsonMeta = const VerificationMeta(
    'pinnedContextJson',
  );
  @override
  late final GeneratedColumn<String> pinnedContextJson =
      GeneratedColumn<String>(
        'pinned_context_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    createdAt,
    updatedAt,
    pinnedContextJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_conversations';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChatConversation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('pinned_context_json')) {
      context.handle(
        _pinnedContextJsonMeta,
        pinnedContextJson.isAcceptableOrUnknown(
          data['pinned_context_json']!,
          _pinnedContextJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChatConversation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatConversation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      pinnedContextJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pinned_context_json'],
      )!,
    );
  }

  @override
  $ChatConversationsTable createAlias(String alias) {
    return $ChatConversationsTable(attachedDatabase, alias);
  }
}

class ChatConversation extends DataClass
    implements Insertable<ChatConversation> {
  final int id;
  final String title;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String pinnedContextJson;
  const ChatConversation({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.updatedAt,
    required this.pinnedContextJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['pinned_context_json'] = Variable<String>(pinnedContextJson);
    return map;
  }

  ChatConversationsCompanion toCompanion(bool nullToAbsent) {
    return ChatConversationsCompanion(
      id: Value(id),
      title: Value(title),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      pinnedContextJson: Value(pinnedContextJson),
    );
  }

  factory ChatConversation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatConversation(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      pinnedContextJson: serializer.fromJson<String>(json['pinnedContextJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'pinnedContextJson': serializer.toJson<String>(pinnedContextJson),
    };
  }

  ChatConversation copyWith({
    int? id,
    String? title,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? pinnedContextJson,
  }) => ChatConversation(
    id: id ?? this.id,
    title: title ?? this.title,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    pinnedContextJson: pinnedContextJson ?? this.pinnedContextJson,
  );
  ChatConversation copyWithCompanion(ChatConversationsCompanion data) {
    return ChatConversation(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      pinnedContextJson: data.pinnedContextJson.present
          ? data.pinnedContextJson.value
          : this.pinnedContextJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatConversation(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('pinnedContextJson: $pinnedContextJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, createdAt, updatedAt, pinnedContextJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatConversation &&
          other.id == this.id &&
          other.title == this.title &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.pinnedContextJson == this.pinnedContextJson);
}

class ChatConversationsCompanion extends UpdateCompanion<ChatConversation> {
  final Value<int> id;
  final Value<String> title;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> pinnedContextJson;
  const ChatConversationsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.pinnedContextJson = const Value.absent(),
  });
  ChatConversationsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.pinnedContextJson = const Value.absent(),
  }) : title = Value(title);
  static Insertable<ChatConversation> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? pinnedContextJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (pinnedContextJson != null) 'pinned_context_json': pinnedContextJson,
    });
  }

  ChatConversationsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? pinnedContextJson,
  }) {
    return ChatConversationsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      pinnedContextJson: pinnedContextJson ?? this.pinnedContextJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (pinnedContextJson.present) {
      map['pinned_context_json'] = Variable<String>(pinnedContextJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatConversationsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('pinnedContextJson: $pinnedContextJson')
          ..write(')'))
        .toString();
  }
}

class $ChatMessagesTable extends ChatMessages
    with TableInfo<$ChatMessagesTable, ChatMessage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatMessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _conversationIdMeta = const VerificationMeta(
    'conversationId',
  );
  @override
  late final GeneratedColumn<int> conversationId = GeneratedColumn<int>(
    'conversation_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES chat_conversations (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('sent'),
  );
  static const VerificationMeta _metadataJsonMeta = const VerificationMeta(
    'metadataJson',
  );
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
    'metadata_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    conversationId,
    role,
    content,
    createdAt,
    status,
    metadataJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChatMessage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('conversation_id')) {
      context.handle(
        _conversationIdMeta,
        conversationId.isAcceptableOrUnknown(
          data['conversation_id']!,
          _conversationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_conversationIdMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
        _metadataJsonMeta,
        metadataJson.isAcceptableOrUnknown(
          data['metadata_json']!,
          _metadataJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChatMessage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatMessage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      conversationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conversation_id'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      metadataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata_json'],
      )!,
    );
  }

  @override
  $ChatMessagesTable createAlias(String alias) {
    return $ChatMessagesTable(attachedDatabase, alias);
  }
}

class ChatMessage extends DataClass implements Insertable<ChatMessage> {
  final int id;
  final int conversationId;
  final String role;
  final String content;
  final DateTime createdAt;
  final String status;
  final String metadataJson;
  const ChatMessage({
    required this.id,
    required this.conversationId,
    required this.role,
    required this.content,
    required this.createdAt,
    required this.status,
    required this.metadataJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['conversation_id'] = Variable<int>(conversationId);
    map['role'] = Variable<String>(role);
    map['content'] = Variable<String>(content);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['status'] = Variable<String>(status);
    map['metadata_json'] = Variable<String>(metadataJson);
    return map;
  }

  ChatMessagesCompanion toCompanion(bool nullToAbsent) {
    return ChatMessagesCompanion(
      id: Value(id),
      conversationId: Value(conversationId),
      role: Value(role),
      content: Value(content),
      createdAt: Value(createdAt),
      status: Value(status),
      metadataJson: Value(metadataJson),
    );
  }

  factory ChatMessage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatMessage(
      id: serializer.fromJson<int>(json['id']),
      conversationId: serializer.fromJson<int>(json['conversationId']),
      role: serializer.fromJson<String>(json['role']),
      content: serializer.fromJson<String>(json['content']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      status: serializer.fromJson<String>(json['status']),
      metadataJson: serializer.fromJson<String>(json['metadataJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'conversationId': serializer.toJson<int>(conversationId),
      'role': serializer.toJson<String>(role),
      'content': serializer.toJson<String>(content),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'status': serializer.toJson<String>(status),
      'metadataJson': serializer.toJson<String>(metadataJson),
    };
  }

  ChatMessage copyWith({
    int? id,
    int? conversationId,
    String? role,
    String? content,
    DateTime? createdAt,
    String? status,
    String? metadataJson,
  }) => ChatMessage(
    id: id ?? this.id,
    conversationId: conversationId ?? this.conversationId,
    role: role ?? this.role,
    content: content ?? this.content,
    createdAt: createdAt ?? this.createdAt,
    status: status ?? this.status,
    metadataJson: metadataJson ?? this.metadataJson,
  );
  ChatMessage copyWithCompanion(ChatMessagesCompanion data) {
    return ChatMessage(
      id: data.id.present ? data.id.value : this.id,
      conversationId: data.conversationId.present
          ? data.conversationId.value
          : this.conversationId,
      role: data.role.present ? data.role.value : this.role,
      content: data.content.present ? data.content.value : this.content,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      status: data.status.present ? data.status.value : this.status,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatMessage(')
          ..write('id: $id, ')
          ..write('conversationId: $conversationId, ')
          ..write('role: $role, ')
          ..write('content: $content, ')
          ..write('createdAt: $createdAt, ')
          ..write('status: $status, ')
          ..write('metadataJson: $metadataJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    conversationId,
    role,
    content,
    createdAt,
    status,
    metadataJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatMessage &&
          other.id == this.id &&
          other.conversationId == this.conversationId &&
          other.role == this.role &&
          other.content == this.content &&
          other.createdAt == this.createdAt &&
          other.status == this.status &&
          other.metadataJson == this.metadataJson);
}

class ChatMessagesCompanion extends UpdateCompanion<ChatMessage> {
  final Value<int> id;
  final Value<int> conversationId;
  final Value<String> role;
  final Value<String> content;
  final Value<DateTime> createdAt;
  final Value<String> status;
  final Value<String> metadataJson;
  const ChatMessagesCompanion({
    this.id = const Value.absent(),
    this.conversationId = const Value.absent(),
    this.role = const Value.absent(),
    this.content = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.status = const Value.absent(),
    this.metadataJson = const Value.absent(),
  });
  ChatMessagesCompanion.insert({
    this.id = const Value.absent(),
    required int conversationId,
    required String role,
    required String content,
    this.createdAt = const Value.absent(),
    this.status = const Value.absent(),
    this.metadataJson = const Value.absent(),
  }) : conversationId = Value(conversationId),
       role = Value(role),
       content = Value(content);
  static Insertable<ChatMessage> custom({
    Expression<int>? id,
    Expression<int>? conversationId,
    Expression<String>? role,
    Expression<String>? content,
    Expression<DateTime>? createdAt,
    Expression<String>? status,
    Expression<String>? metadataJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (conversationId != null) 'conversation_id': conversationId,
      if (role != null) 'role': role,
      if (content != null) 'content': content,
      if (createdAt != null) 'created_at': createdAt,
      if (status != null) 'status': status,
      if (metadataJson != null) 'metadata_json': metadataJson,
    });
  }

  ChatMessagesCompanion copyWith({
    Value<int>? id,
    Value<int>? conversationId,
    Value<String>? role,
    Value<String>? content,
    Value<DateTime>? createdAt,
    Value<String>? status,
    Value<String>? metadataJson,
  }) {
    return ChatMessagesCompanion(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      role: role ?? this.role,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      metadataJson: metadataJson ?? this.metadataJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (conversationId.present) {
      map['conversation_id'] = Variable<int>(conversationId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatMessagesCompanion(')
          ..write('id: $id, ')
          ..write('conversationId: $conversationId, ')
          ..write('role: $role, ')
          ..write('content: $content, ')
          ..write('createdAt: $createdAt, ')
          ..write('status: $status, ')
          ..write('metadataJson: $metadataJson')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String key;
  final String value;
  const AppSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppSetting copyWith({String? key, String? value}) =>
      AppSetting(key: key ?? this.key, value: value ?? this.value);
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TrainingSessionsTable trainingSessions = $TrainingSessionsTable(
    this,
  );
  late final $ErrorRecordsTable errorRecords = $ErrorRecordsTable(this);
  late final $DailyReviewsTable dailyReviews = $DailyReviewsTable(this);
  late final $WeeklyReviewsTable weeklyReviews = $WeeklyReviewsTable(this);
  late final $ChatConversationsTable chatConversations =
      $ChatConversationsTable(this);
  late final $ChatMessagesTable chatMessages = $ChatMessagesTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    trainingSessions,
    errorRecords,
    dailyReviews,
    weeklyReviews,
    chatConversations,
    chatMessages,
    appSettings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'chat_conversations',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('chat_messages', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$TrainingSessionsTableCreateCompanionBuilder =
    TrainingSessionsCompanion Function({
      Value<int> id,
      required String trainingType,
      required String mode,
      required String templateId,
      Value<String> status,
      Value<String> answersJson,
      Value<String> selfReviewJson,
      Value<String> aiFeedbackJson,
      Value<String> nextSuggestion,
      Value<DateTime> createdAt,
      Value<DateTime?> submittedAt,
      Value<DateTime?> completedAt,
    });
typedef $$TrainingSessionsTableUpdateCompanionBuilder =
    TrainingSessionsCompanion Function({
      Value<int> id,
      Value<String> trainingType,
      Value<String> mode,
      Value<String> templateId,
      Value<String> status,
      Value<String> answersJson,
      Value<String> selfReviewJson,
      Value<String> aiFeedbackJson,
      Value<String> nextSuggestion,
      Value<DateTime> createdAt,
      Value<DateTime?> submittedAt,
      Value<DateTime?> completedAt,
    });

final class $$TrainingSessionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $TrainingSessionsTable, TrainingSession> {
  $$TrainingSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ErrorRecordsTable, List<ErrorRecord>>
  _errorRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.errorRecords,
    aliasName: $_aliasNameGenerator(
      db.trainingSessions.id,
      db.errorRecords.sessionId,
    ),
  );

  $$ErrorRecordsTableProcessedTableManager get errorRecordsRefs {
    final manager = $$ErrorRecordsTableTableManager(
      $_db,
      $_db.errorRecords,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_errorRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TrainingSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $TrainingSessionsTable> {
  $$TrainingSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trainingType => $composableBuilder(
    column: $table.trainingType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answersJson => $composableBuilder(
    column: $table.answersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get selfReviewJson => $composableBuilder(
    column: $table.selfReviewJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aiFeedbackJson => $composableBuilder(
    column: $table.aiFeedbackJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextSuggestion => $composableBuilder(
    column: $table.nextSuggestion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> errorRecordsRefs(
    Expression<bool> Function($$ErrorRecordsTableFilterComposer f) f,
  ) {
    final $$ErrorRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.errorRecords,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ErrorRecordsTableFilterComposer(
            $db: $db,
            $table: $db.errorRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrainingSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrainingSessionsTable> {
  $$TrainingSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trainingType => $composableBuilder(
    column: $table.trainingType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answersJson => $composableBuilder(
    column: $table.answersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get selfReviewJson => $composableBuilder(
    column: $table.selfReviewJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aiFeedbackJson => $composableBuilder(
    column: $table.aiFeedbackJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextSuggestion => $composableBuilder(
    column: $table.nextSuggestion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrainingSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrainingSessionsTable> {
  $$TrainingSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get trainingType => $composableBuilder(
    column: $table.trainingType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get templateId => $composableBuilder(
    column: $table.templateId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get answersJson => $composableBuilder(
    column: $table.answersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get selfReviewJson => $composableBuilder(
    column: $table.selfReviewJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get aiFeedbackJson => $composableBuilder(
    column: $table.aiFeedbackJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nextSuggestion => $composableBuilder(
    column: $table.nextSuggestion,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  Expression<T> errorRecordsRefs<T extends Object>(
    Expression<T> Function($$ErrorRecordsTableAnnotationComposer a) f,
  ) {
    final $$ErrorRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.errorRecords,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ErrorRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.errorRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrainingSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrainingSessionsTable,
          TrainingSession,
          $$TrainingSessionsTableFilterComposer,
          $$TrainingSessionsTableOrderingComposer,
          $$TrainingSessionsTableAnnotationComposer,
          $$TrainingSessionsTableCreateCompanionBuilder,
          $$TrainingSessionsTableUpdateCompanionBuilder,
          (TrainingSession, $$TrainingSessionsTableReferences),
          TrainingSession,
          PrefetchHooks Function({bool errorRecordsRefs})
        > {
  $$TrainingSessionsTableTableManager(
    _$AppDatabase db,
    $TrainingSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrainingSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrainingSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrainingSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> trainingType = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String> templateId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> answersJson = const Value.absent(),
                Value<String> selfReviewJson = const Value.absent(),
                Value<String> aiFeedbackJson = const Value.absent(),
                Value<String> nextSuggestion = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> submittedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => TrainingSessionsCompanion(
                id: id,
                trainingType: trainingType,
                mode: mode,
                templateId: templateId,
                status: status,
                answersJson: answersJson,
                selfReviewJson: selfReviewJson,
                aiFeedbackJson: aiFeedbackJson,
                nextSuggestion: nextSuggestion,
                createdAt: createdAt,
                submittedAt: submittedAt,
                completedAt: completedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String trainingType,
                required String mode,
                required String templateId,
                Value<String> status = const Value.absent(),
                Value<String> answersJson = const Value.absent(),
                Value<String> selfReviewJson = const Value.absent(),
                Value<String> aiFeedbackJson = const Value.absent(),
                Value<String> nextSuggestion = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> submittedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => TrainingSessionsCompanion.insert(
                id: id,
                trainingType: trainingType,
                mode: mode,
                templateId: templateId,
                status: status,
                answersJson: answersJson,
                selfReviewJson: selfReviewJson,
                aiFeedbackJson: aiFeedbackJson,
                nextSuggestion: nextSuggestion,
                createdAt: createdAt,
                submittedAt: submittedAt,
                completedAt: completedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TrainingSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({errorRecordsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (errorRecordsRefs) db.errorRecords],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (errorRecordsRefs)
                    await $_getPrefetchedData<
                      TrainingSession,
                      $TrainingSessionsTable,
                      ErrorRecord
                    >(
                      currentTable: table,
                      referencedTable: $$TrainingSessionsTableReferences
                          ._errorRecordsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TrainingSessionsTableReferences(
                            db,
                            table,
                            p0,
                          ).errorRecordsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.sessionId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TrainingSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrainingSessionsTable,
      TrainingSession,
      $$TrainingSessionsTableFilterComposer,
      $$TrainingSessionsTableOrderingComposer,
      $$TrainingSessionsTableAnnotationComposer,
      $$TrainingSessionsTableCreateCompanionBuilder,
      $$TrainingSessionsTableUpdateCompanionBuilder,
      (TrainingSession, $$TrainingSessionsTableReferences),
      TrainingSession,
      PrefetchHooks Function({bool errorRecordsRefs})
    >;
typedef $$ErrorRecordsTableCreateCompanionBuilder =
    ErrorRecordsCompanion Function({
      Value<int> id,
      Value<int?> sessionId,
      Value<DateTime> date,
      required String trainingType,
      required String title,
      required String description,
      required String errorType,
      required String triggerScene,
      required String thoughtAtTheTime,
      required String betterPractice,
      required String nextReminder,
      Value<bool> repeated,
      Value<bool> improved,
    });
typedef $$ErrorRecordsTableUpdateCompanionBuilder =
    ErrorRecordsCompanion Function({
      Value<int> id,
      Value<int?> sessionId,
      Value<DateTime> date,
      Value<String> trainingType,
      Value<String> title,
      Value<String> description,
      Value<String> errorType,
      Value<String> triggerScene,
      Value<String> thoughtAtTheTime,
      Value<String> betterPractice,
      Value<String> nextReminder,
      Value<bool> repeated,
      Value<bool> improved,
    });

final class $$ErrorRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $ErrorRecordsTable, ErrorRecord> {
  $$ErrorRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TrainingSessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.trainingSessions.createAlias(
        $_aliasNameGenerator(db.errorRecords.sessionId, db.trainingSessions.id),
      );

  $$TrainingSessionsTableProcessedTableManager? get sessionId {
    final $_column = $_itemColumn<int>('session_id');
    if ($_column == null) return null;
    final manager = $$TrainingSessionsTableTableManager(
      $_db,
      $_db.trainingSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ErrorRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $ErrorRecordsTable> {
  $$ErrorRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trainingType => $composableBuilder(
    column: $table.trainingType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorType => $composableBuilder(
    column: $table.errorType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get triggerScene => $composableBuilder(
    column: $table.triggerScene,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thoughtAtTheTime => $composableBuilder(
    column: $table.thoughtAtTheTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get betterPractice => $composableBuilder(
    column: $table.betterPractice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextReminder => $composableBuilder(
    column: $table.nextReminder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get repeated => $composableBuilder(
    column: $table.repeated,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get improved => $composableBuilder(
    column: $table.improved,
    builder: (column) => ColumnFilters(column),
  );

  $$TrainingSessionsTableFilterComposer get sessionId {
    final $$TrainingSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.trainingSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingSessionsTableFilterComposer(
            $db: $db,
            $table: $db.trainingSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ErrorRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $ErrorRecordsTable> {
  $$ErrorRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trainingType => $composableBuilder(
    column: $table.trainingType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorType => $composableBuilder(
    column: $table.errorType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get triggerScene => $composableBuilder(
    column: $table.triggerScene,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thoughtAtTheTime => $composableBuilder(
    column: $table.thoughtAtTheTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get betterPractice => $composableBuilder(
    column: $table.betterPractice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextReminder => $composableBuilder(
    column: $table.nextReminder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get repeated => $composableBuilder(
    column: $table.repeated,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get improved => $composableBuilder(
    column: $table.improved,
    builder: (column) => ColumnOrderings(column),
  );

  $$TrainingSessionsTableOrderingComposer get sessionId {
    final $$TrainingSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.trainingSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.trainingSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ErrorRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ErrorRecordsTable> {
  $$ErrorRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get trainingType => $composableBuilder(
    column: $table.trainingType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorType =>
      $composableBuilder(column: $table.errorType, builder: (column) => column);

  GeneratedColumn<String> get triggerScene => $composableBuilder(
    column: $table.triggerScene,
    builder: (column) => column,
  );

  GeneratedColumn<String> get thoughtAtTheTime => $composableBuilder(
    column: $table.thoughtAtTheTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get betterPractice => $composableBuilder(
    column: $table.betterPractice,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nextReminder => $composableBuilder(
    column: $table.nextReminder,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get repeated =>
      $composableBuilder(column: $table.repeated, builder: (column) => column);

  GeneratedColumn<bool> get improved =>
      $composableBuilder(column: $table.improved, builder: (column) => column);

  $$TrainingSessionsTableAnnotationComposer get sessionId {
    final $$TrainingSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.trainingSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.trainingSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ErrorRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ErrorRecordsTable,
          ErrorRecord,
          $$ErrorRecordsTableFilterComposer,
          $$ErrorRecordsTableOrderingComposer,
          $$ErrorRecordsTableAnnotationComposer,
          $$ErrorRecordsTableCreateCompanionBuilder,
          $$ErrorRecordsTableUpdateCompanionBuilder,
          (ErrorRecord, $$ErrorRecordsTableReferences),
          ErrorRecord,
          PrefetchHooks Function({bool sessionId})
        > {
  $$ErrorRecordsTableTableManager(_$AppDatabase db, $ErrorRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ErrorRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ErrorRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ErrorRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> sessionId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> trainingType = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> errorType = const Value.absent(),
                Value<String> triggerScene = const Value.absent(),
                Value<String> thoughtAtTheTime = const Value.absent(),
                Value<String> betterPractice = const Value.absent(),
                Value<String> nextReminder = const Value.absent(),
                Value<bool> repeated = const Value.absent(),
                Value<bool> improved = const Value.absent(),
              }) => ErrorRecordsCompanion(
                id: id,
                sessionId: sessionId,
                date: date,
                trainingType: trainingType,
                title: title,
                description: description,
                errorType: errorType,
                triggerScene: triggerScene,
                thoughtAtTheTime: thoughtAtTheTime,
                betterPractice: betterPractice,
                nextReminder: nextReminder,
                repeated: repeated,
                improved: improved,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> sessionId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                required String trainingType,
                required String title,
                required String description,
                required String errorType,
                required String triggerScene,
                required String thoughtAtTheTime,
                required String betterPractice,
                required String nextReminder,
                Value<bool> repeated = const Value.absent(),
                Value<bool> improved = const Value.absent(),
              }) => ErrorRecordsCompanion.insert(
                id: id,
                sessionId: sessionId,
                date: date,
                trainingType: trainingType,
                title: title,
                description: description,
                errorType: errorType,
                triggerScene: triggerScene,
                thoughtAtTheTime: thoughtAtTheTime,
                betterPractice: betterPractice,
                nextReminder: nextReminder,
                repeated: repeated,
                improved: improved,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ErrorRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$ErrorRecordsTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn: $$ErrorRecordsTableReferences
                                    ._sessionIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ErrorRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ErrorRecordsTable,
      ErrorRecord,
      $$ErrorRecordsTableFilterComposer,
      $$ErrorRecordsTableOrderingComposer,
      $$ErrorRecordsTableAnnotationComposer,
      $$ErrorRecordsTableCreateCompanionBuilder,
      $$ErrorRecordsTableUpdateCompanionBuilder,
      (ErrorRecord, $$ErrorRecordsTableReferences),
      ErrorRecord,
      PrefetchHooks Function({bool sessionId})
    >;
typedef $$DailyReviewsTableCreateCompanionBuilder =
    DailyReviewsCompanion Function({
      Value<int> id,
      required DateTime date,
      required String completedTraining,
      required String outputs,
      required String exposedErrors,
      required String tomorrowFix,
      Value<DateTime> createdAt,
    });
typedef $$DailyReviewsTableUpdateCompanionBuilder =
    DailyReviewsCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<String> completedTraining,
      Value<String> outputs,
      Value<String> exposedErrors,
      Value<String> tomorrowFix,
      Value<DateTime> createdAt,
    });

class $$DailyReviewsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyReviewsTable> {
  $$DailyReviewsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completedTraining => $composableBuilder(
    column: $table.completedTraining,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outputs => $composableBuilder(
    column: $table.outputs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exposedErrors => $composableBuilder(
    column: $table.exposedErrors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tomorrowFix => $composableBuilder(
    column: $table.tomorrowFix,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyReviewsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyReviewsTable> {
  $$DailyReviewsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completedTraining => $composableBuilder(
    column: $table.completedTraining,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outputs => $composableBuilder(
    column: $table.outputs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exposedErrors => $composableBuilder(
    column: $table.exposedErrors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tomorrowFix => $composableBuilder(
    column: $table.tomorrowFix,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyReviewsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyReviewsTable> {
  $$DailyReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get completedTraining => $composableBuilder(
    column: $table.completedTraining,
    builder: (column) => column,
  );

  GeneratedColumn<String> get outputs =>
      $composableBuilder(column: $table.outputs, builder: (column) => column);

  GeneratedColumn<String> get exposedErrors => $composableBuilder(
    column: $table.exposedErrors,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tomorrowFix => $composableBuilder(
    column: $table.tomorrowFix,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$DailyReviewsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyReviewsTable,
          DailyReview,
          $$DailyReviewsTableFilterComposer,
          $$DailyReviewsTableOrderingComposer,
          $$DailyReviewsTableAnnotationComposer,
          $$DailyReviewsTableCreateCompanionBuilder,
          $$DailyReviewsTableUpdateCompanionBuilder,
          (
            DailyReview,
            BaseReferences<_$AppDatabase, $DailyReviewsTable, DailyReview>,
          ),
          DailyReview,
          PrefetchHooks Function()
        > {
  $$DailyReviewsTableTableManager(_$AppDatabase db, $DailyReviewsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> completedTraining = const Value.absent(),
                Value<String> outputs = const Value.absent(),
                Value<String> exposedErrors = const Value.absent(),
                Value<String> tomorrowFix = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => DailyReviewsCompanion(
                id: id,
                date: date,
                completedTraining: completedTraining,
                outputs: outputs,
                exposedErrors: exposedErrors,
                tomorrowFix: tomorrowFix,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                required String completedTraining,
                required String outputs,
                required String exposedErrors,
                required String tomorrowFix,
                Value<DateTime> createdAt = const Value.absent(),
              }) => DailyReviewsCompanion.insert(
                id: id,
                date: date,
                completedTraining: completedTraining,
                outputs: outputs,
                exposedErrors: exposedErrors,
                tomorrowFix: tomorrowFix,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyReviewsTable,
      DailyReview,
      $$DailyReviewsTableFilterComposer,
      $$DailyReviewsTableOrderingComposer,
      $$DailyReviewsTableAnnotationComposer,
      $$DailyReviewsTableCreateCompanionBuilder,
      $$DailyReviewsTableUpdateCompanionBuilder,
      (
        DailyReview,
        BaseReferences<_$AppDatabase, $DailyReviewsTable, DailyReview>,
      ),
      DailyReview,
      PrefetchHooks Function()
    >;
typedef $$WeeklyReviewsTableCreateCompanionBuilder =
    WeeklyReviewsCompanion Function({
      Value<int> id,
      required DateTime weekStart,
      Value<int> trainingDays,
      Value<int> cognitiveCount,
      Value<int> communicationCount,
      Value<int> outputCount,
      Value<int> errorCount,
      Value<String> repeatedTop3Json,
      required String mostValuableTraining,
      required String keepNextWeek,
      required String reduceNextWeek,
      required String focusNextWeek,
      Value<DateTime> createdAt,
    });
typedef $$WeeklyReviewsTableUpdateCompanionBuilder =
    WeeklyReviewsCompanion Function({
      Value<int> id,
      Value<DateTime> weekStart,
      Value<int> trainingDays,
      Value<int> cognitiveCount,
      Value<int> communicationCount,
      Value<int> outputCount,
      Value<int> errorCount,
      Value<String> repeatedTop3Json,
      Value<String> mostValuableTraining,
      Value<String> keepNextWeek,
      Value<String> reduceNextWeek,
      Value<String> focusNextWeek,
      Value<DateTime> createdAt,
    });

class $$WeeklyReviewsTableFilterComposer
    extends Composer<_$AppDatabase, $WeeklyReviewsTable> {
  $$WeeklyReviewsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get weekStart => $composableBuilder(
    column: $table.weekStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get trainingDays => $composableBuilder(
    column: $table.trainingDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cognitiveCount => $composableBuilder(
    column: $table.cognitiveCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get communicationCount => $composableBuilder(
    column: $table.communicationCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get outputCount => $composableBuilder(
    column: $table.outputCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get errorCount => $composableBuilder(
    column: $table.errorCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get repeatedTop3Json => $composableBuilder(
    column: $table.repeatedTop3Json,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mostValuableTraining => $composableBuilder(
    column: $table.mostValuableTraining,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keepNextWeek => $composableBuilder(
    column: $table.keepNextWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reduceNextWeek => $composableBuilder(
    column: $table.reduceNextWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get focusNextWeek => $composableBuilder(
    column: $table.focusNextWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeeklyReviewsTableOrderingComposer
    extends Composer<_$AppDatabase, $WeeklyReviewsTable> {
  $$WeeklyReviewsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get weekStart => $composableBuilder(
    column: $table.weekStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get trainingDays => $composableBuilder(
    column: $table.trainingDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cognitiveCount => $composableBuilder(
    column: $table.cognitiveCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get communicationCount => $composableBuilder(
    column: $table.communicationCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get outputCount => $composableBuilder(
    column: $table.outputCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get errorCount => $composableBuilder(
    column: $table.errorCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repeatedTop3Json => $composableBuilder(
    column: $table.repeatedTop3Json,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mostValuableTraining => $composableBuilder(
    column: $table.mostValuableTraining,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keepNextWeek => $composableBuilder(
    column: $table.keepNextWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reduceNextWeek => $composableBuilder(
    column: $table.reduceNextWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get focusNextWeek => $composableBuilder(
    column: $table.focusNextWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeeklyReviewsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeeklyReviewsTable> {
  $$WeeklyReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get weekStart =>
      $composableBuilder(column: $table.weekStart, builder: (column) => column);

  GeneratedColumn<int> get trainingDays => $composableBuilder(
    column: $table.trainingDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cognitiveCount => $composableBuilder(
    column: $table.cognitiveCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get communicationCount => $composableBuilder(
    column: $table.communicationCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get outputCount => $composableBuilder(
    column: $table.outputCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get errorCount => $composableBuilder(
    column: $table.errorCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get repeatedTop3Json => $composableBuilder(
    column: $table.repeatedTop3Json,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mostValuableTraining => $composableBuilder(
    column: $table.mostValuableTraining,
    builder: (column) => column,
  );

  GeneratedColumn<String> get keepNextWeek => $composableBuilder(
    column: $table.keepNextWeek,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reduceNextWeek => $composableBuilder(
    column: $table.reduceNextWeek,
    builder: (column) => column,
  );

  GeneratedColumn<String> get focusNextWeek => $composableBuilder(
    column: $table.focusNextWeek,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$WeeklyReviewsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeeklyReviewsTable,
          WeeklyReview,
          $$WeeklyReviewsTableFilterComposer,
          $$WeeklyReviewsTableOrderingComposer,
          $$WeeklyReviewsTableAnnotationComposer,
          $$WeeklyReviewsTableCreateCompanionBuilder,
          $$WeeklyReviewsTableUpdateCompanionBuilder,
          (
            WeeklyReview,
            BaseReferences<_$AppDatabase, $WeeklyReviewsTable, WeeklyReview>,
          ),
          WeeklyReview,
          PrefetchHooks Function()
        > {
  $$WeeklyReviewsTableTableManager(_$AppDatabase db, $WeeklyReviewsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeeklyReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeeklyReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeeklyReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> weekStart = const Value.absent(),
                Value<int> trainingDays = const Value.absent(),
                Value<int> cognitiveCount = const Value.absent(),
                Value<int> communicationCount = const Value.absent(),
                Value<int> outputCount = const Value.absent(),
                Value<int> errorCount = const Value.absent(),
                Value<String> repeatedTop3Json = const Value.absent(),
                Value<String> mostValuableTraining = const Value.absent(),
                Value<String> keepNextWeek = const Value.absent(),
                Value<String> reduceNextWeek = const Value.absent(),
                Value<String> focusNextWeek = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => WeeklyReviewsCompanion(
                id: id,
                weekStart: weekStart,
                trainingDays: trainingDays,
                cognitiveCount: cognitiveCount,
                communicationCount: communicationCount,
                outputCount: outputCount,
                errorCount: errorCount,
                repeatedTop3Json: repeatedTop3Json,
                mostValuableTraining: mostValuableTraining,
                keepNextWeek: keepNextWeek,
                reduceNextWeek: reduceNextWeek,
                focusNextWeek: focusNextWeek,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime weekStart,
                Value<int> trainingDays = const Value.absent(),
                Value<int> cognitiveCount = const Value.absent(),
                Value<int> communicationCount = const Value.absent(),
                Value<int> outputCount = const Value.absent(),
                Value<int> errorCount = const Value.absent(),
                Value<String> repeatedTop3Json = const Value.absent(),
                required String mostValuableTraining,
                required String keepNextWeek,
                required String reduceNextWeek,
                required String focusNextWeek,
                Value<DateTime> createdAt = const Value.absent(),
              }) => WeeklyReviewsCompanion.insert(
                id: id,
                weekStart: weekStart,
                trainingDays: trainingDays,
                cognitiveCount: cognitiveCount,
                communicationCount: communicationCount,
                outputCount: outputCount,
                errorCount: errorCount,
                repeatedTop3Json: repeatedTop3Json,
                mostValuableTraining: mostValuableTraining,
                keepNextWeek: keepNextWeek,
                reduceNextWeek: reduceNextWeek,
                focusNextWeek: focusNextWeek,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeeklyReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeeklyReviewsTable,
      WeeklyReview,
      $$WeeklyReviewsTableFilterComposer,
      $$WeeklyReviewsTableOrderingComposer,
      $$WeeklyReviewsTableAnnotationComposer,
      $$WeeklyReviewsTableCreateCompanionBuilder,
      $$WeeklyReviewsTableUpdateCompanionBuilder,
      (
        WeeklyReview,
        BaseReferences<_$AppDatabase, $WeeklyReviewsTable, WeeklyReview>,
      ),
      WeeklyReview,
      PrefetchHooks Function()
    >;
typedef $$ChatConversationsTableCreateCompanionBuilder =
    ChatConversationsCompanion Function({
      Value<int> id,
      required String title,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> pinnedContextJson,
    });
typedef $$ChatConversationsTableUpdateCompanionBuilder =
    ChatConversationsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> pinnedContextJson,
    });

final class $$ChatConversationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ChatConversationsTable,
          ChatConversation
        > {
  $$ChatConversationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ChatMessagesTable, List<ChatMessage>>
  _chatMessagesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.chatMessages,
    aliasName: $_aliasNameGenerator(
      db.chatConversations.id,
      db.chatMessages.conversationId,
    ),
  );

  $$ChatMessagesTableProcessedTableManager get chatMessagesRefs {
    final manager = $$ChatMessagesTableTableManager(
      $_db,
      $_db.chatMessages,
    ).filter((f) => f.conversationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_chatMessagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChatConversationsTableFilterComposer
    extends Composer<_$AppDatabase, $ChatConversationsTable> {
  $$ChatConversationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinnedContextJson => $composableBuilder(
    column: $table.pinnedContextJson,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> chatMessagesRefs(
    Expression<bool> Function($$ChatMessagesTableFilterComposer f) f,
  ) {
    final $$ChatMessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chatMessages,
      getReferencedColumn: (t) => t.conversationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatMessagesTableFilterComposer(
            $db: $db,
            $table: $db.chatMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChatConversationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatConversationsTable> {
  $$ChatConversationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinnedContextJson => $composableBuilder(
    column: $table.pinnedContextJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChatConversationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatConversationsTable> {
  $$ChatConversationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get pinnedContextJson => $composableBuilder(
    column: $table.pinnedContextJson,
    builder: (column) => column,
  );

  Expression<T> chatMessagesRefs<T extends Object>(
    Expression<T> Function($$ChatMessagesTableAnnotationComposer a) f,
  ) {
    final $$ChatMessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.chatMessages,
      getReferencedColumn: (t) => t.conversationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatMessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.chatMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChatConversationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChatConversationsTable,
          ChatConversation,
          $$ChatConversationsTableFilterComposer,
          $$ChatConversationsTableOrderingComposer,
          $$ChatConversationsTableAnnotationComposer,
          $$ChatConversationsTableCreateCompanionBuilder,
          $$ChatConversationsTableUpdateCompanionBuilder,
          (ChatConversation, $$ChatConversationsTableReferences),
          ChatConversation,
          PrefetchHooks Function({bool chatMessagesRefs})
        > {
  $$ChatConversationsTableTableManager(
    _$AppDatabase db,
    $ChatConversationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatConversationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatConversationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatConversationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> pinnedContextJson = const Value.absent(),
              }) => ChatConversationsCompanion(
                id: id,
                title: title,
                createdAt: createdAt,
                updatedAt: updatedAt,
                pinnedContextJson: pinnedContextJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> pinnedContextJson = const Value.absent(),
              }) => ChatConversationsCompanion.insert(
                id: id,
                title: title,
                createdAt: createdAt,
                updatedAt: updatedAt,
                pinnedContextJson: pinnedContextJson,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ChatConversationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({chatMessagesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (chatMessagesRefs) db.chatMessages],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (chatMessagesRefs)
                    await $_getPrefetchedData<
                      ChatConversation,
                      $ChatConversationsTable,
                      ChatMessage
                    >(
                      currentTable: table,
                      referencedTable: $$ChatConversationsTableReferences
                          ._chatMessagesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ChatConversationsTableReferences(
                            db,
                            table,
                            p0,
                          ).chatMessagesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.conversationId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ChatConversationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChatConversationsTable,
      ChatConversation,
      $$ChatConversationsTableFilterComposer,
      $$ChatConversationsTableOrderingComposer,
      $$ChatConversationsTableAnnotationComposer,
      $$ChatConversationsTableCreateCompanionBuilder,
      $$ChatConversationsTableUpdateCompanionBuilder,
      (ChatConversation, $$ChatConversationsTableReferences),
      ChatConversation,
      PrefetchHooks Function({bool chatMessagesRefs})
    >;
typedef $$ChatMessagesTableCreateCompanionBuilder =
    ChatMessagesCompanion Function({
      Value<int> id,
      required int conversationId,
      required String role,
      required String content,
      Value<DateTime> createdAt,
      Value<String> status,
      Value<String> metadataJson,
    });
typedef $$ChatMessagesTableUpdateCompanionBuilder =
    ChatMessagesCompanion Function({
      Value<int> id,
      Value<int> conversationId,
      Value<String> role,
      Value<String> content,
      Value<DateTime> createdAt,
      Value<String> status,
      Value<String> metadataJson,
    });

final class $$ChatMessagesTableReferences
    extends BaseReferences<_$AppDatabase, $ChatMessagesTable, ChatMessage> {
  $$ChatMessagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChatConversationsTable _conversationIdTable(_$AppDatabase db) =>
      db.chatConversations.createAlias(
        $_aliasNameGenerator(
          db.chatMessages.conversationId,
          db.chatConversations.id,
        ),
      );

  $$ChatConversationsTableProcessedTableManager get conversationId {
    final $_column = $_itemColumn<int>('conversation_id')!;

    final manager = $$ChatConversationsTableTableManager(
      $_db,
      $_db.chatConversations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conversationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ChatMessagesTableFilterComposer
    extends Composer<_$AppDatabase, $ChatMessagesTable> {
  $$ChatMessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnFilters(column),
  );

  $$ChatConversationsTableFilterComposer get conversationId {
    final $$ChatConversationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.conversationId,
      referencedTable: $db.chatConversations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatConversationsTableFilterComposer(
            $db: $db,
            $table: $db.chatConversations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatMessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatMessagesTable> {
  $$ChatMessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChatConversationsTableOrderingComposer get conversationId {
    final $$ChatConversationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.conversationId,
      referencedTable: $db.chatConversations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatConversationsTableOrderingComposer(
            $db: $db,
            $table: $db.chatConversations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ChatMessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatMessagesTable> {
  $$ChatMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );

  $$ChatConversationsTableAnnotationComposer get conversationId {
    final $$ChatConversationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.conversationId,
          referencedTable: $db.chatConversations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ChatConversationsTableAnnotationComposer(
                $db: $db,
                $table: $db.chatConversations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ChatMessagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChatMessagesTable,
          ChatMessage,
          $$ChatMessagesTableFilterComposer,
          $$ChatMessagesTableOrderingComposer,
          $$ChatMessagesTableAnnotationComposer,
          $$ChatMessagesTableCreateCompanionBuilder,
          $$ChatMessagesTableUpdateCompanionBuilder,
          (ChatMessage, $$ChatMessagesTableReferences),
          ChatMessage,
          PrefetchHooks Function({bool conversationId})
        > {
  $$ChatMessagesTableTableManager(_$AppDatabase db, $ChatMessagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> conversationId = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
              }) => ChatMessagesCompanion(
                id: id,
                conversationId: conversationId,
                role: role,
                content: content,
                createdAt: createdAt,
                status: status,
                metadataJson: metadataJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int conversationId,
                required String role,
                required String content,
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> metadataJson = const Value.absent(),
              }) => ChatMessagesCompanion.insert(
                id: id,
                conversationId: conversationId,
                role: role,
                content: content,
                createdAt: createdAt,
                status: status,
                metadataJson: metadataJson,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ChatMessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({conversationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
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
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (conversationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.conversationId,
                                referencedTable: $$ChatMessagesTableReferences
                                    ._conversationIdTable(db),
                                referencedColumn: $$ChatMessagesTableReferences
                                    ._conversationIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ChatMessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChatMessagesTable,
      ChatMessage,
      $$ChatMessagesTableFilterComposer,
      $$ChatMessagesTableOrderingComposer,
      $$ChatMessagesTableAnnotationComposer,
      $$ChatMessagesTableCreateCompanionBuilder,
      $$ChatMessagesTableUpdateCompanionBuilder,
      (ChatMessage, $$ChatMessagesTableReferences),
      ChatMessage,
      PrefetchHooks Function({bool conversationId})
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TrainingSessionsTableTableManager get trainingSessions =>
      $$TrainingSessionsTableTableManager(_db, _db.trainingSessions);
  $$ErrorRecordsTableTableManager get errorRecords =>
      $$ErrorRecordsTableTableManager(_db, _db.errorRecords);
  $$DailyReviewsTableTableManager get dailyReviews =>
      $$DailyReviewsTableTableManager(_db, _db.dailyReviews);
  $$WeeklyReviewsTableTableManager get weeklyReviews =>
      $$WeeklyReviewsTableTableManager(_db, _db.weeklyReviews);
  $$ChatConversationsTableTableManager get chatConversations =>
      $$ChatConversationsTableTableManager(_db, _db.chatConversations);
  $$ChatMessagesTableTableManager get chatMessages =>
      $$ChatMessagesTableTableManager(_db, _db.chatMessages);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
