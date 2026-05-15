import 'dart:convert';

import 'package:drift/drift.dart';

import '../domain/ai_feedback_service.dart';
import '../domain/training_content.dart';
import 'app_database.dart';

class AppRepository {
  AppRepository(this.db);

  final AppDatabase db;

  Stream<List<TrainingSession>> watchSessions() {
    return (db.select(db.trainingSessions)
          ..orderBy([(row) => OrderingTerm.desc(row.createdAt)]))
        .watch();
  }

  Stream<List<ErrorRecord>> watchErrors() {
    return (db.select(db.errorRecords)
          ..orderBy([(row) => OrderingTerm.desc(row.date)]))
        .watch();
  }

  Stream<List<DailyReview>> watchDailyReviews() {
    return (db.select(db.dailyReviews)
          ..orderBy([(row) => OrderingTerm.desc(row.date)]))
        .watch();
  }

  Stream<List<WeeklyReview>> watchWeeklyReviews() {
    return (db.select(db.weeklyReviews)
          ..orderBy([(row) => OrderingTerm.desc(row.weekStart)]))
        .watch();
  }

  Stream<List<ChatConversation>> watchChatConversations() {
    return (db.select(db.chatConversations)
          ..orderBy([(row) => OrderingTerm.desc(row.updatedAt)]))
        .watch();
  }

  Stream<List<ChatMessage>> watchChatMessages(int conversationId) {
    return (db.select(db.chatMessages)
          ..where((row) => row.conversationId.equals(conversationId))
          ..orderBy([(row) => OrderingTerm.asc(row.createdAt)]))
        .watch();
  }

  Future<List<TrainingSession>> getSessions() {
    return (db.select(db.trainingSessions)
          ..orderBy([(row) => OrderingTerm.desc(row.createdAt)]))
        .get();
  }

  Future<List<ErrorRecord>> getErrors() {
    return (db.select(db.errorRecords)
          ..orderBy([(row) => OrderingTerm.desc(row.date)]))
        .get();
  }

  Future<List<ChatMessage>> getChatMessages(int conversationId) {
    return (db.select(db.chatMessages)
          ..where((row) => row.conversationId.equals(conversationId))
          ..orderBy([(row) => OrderingTerm.asc(row.createdAt)]))
        .get();
  }

  Future<TrainingSession?> getSession(int id) {
    return (db.select(db.trainingSessions)..where((row) => row.id.equals(id)))
        .getSingleOrNull();
  }

  Future<int> createChatConversation({String title = '新的对话'}) {
    final now = DateTime.now();
    return db.into(db.chatConversations).insert(
          ChatConversationsCompanion.insert(
            title: title,
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
        );
  }

  Future<void> renameChatConversation(int id, String title) {
    final safeTitle = title.trim().isEmpty ? '未命名对话' : title.trim();
    return (db.update(db.chatConversations)..where((row) => row.id.equals(id)))
        .write(
      ChatConversationsCompanion(
        title: Value(safeTitle),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deleteChatConversation(int id) {
    return (db.delete(db.chatConversations)..where((row) => row.id.equals(id)))
        .go();
  }

  Future<void> updateChatContext(
    int id,
    Map<String, bool> pinnedContext,
  ) {
    return (db.update(db.chatConversations)..where((row) => row.id.equals(id)))
        .write(
      ChatConversationsCompanion(
        pinnedContextJson: Value(jsonEncode(pinnedContext)),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<int> addChatMessage({
    required int conversationId,
    required String role,
    required String content,
    String status = 'sent',
    Map<String, Object?> metadata = const {},
  }) async {
    final id = await db.into(db.chatMessages).insert(
          ChatMessagesCompanion.insert(
            conversationId: conversationId,
            role: role,
            content: content,
            status: Value(status),
            metadataJson: Value(jsonEncode(metadata)),
          ),
        );
    await (db.update(db.chatConversations)
          ..where((row) => row.id.equals(conversationId)))
        .write(ChatConversationsCompanion(updatedAt: Value(DateTime.now())));
    return id;
  }

  Future<int> saveDraft({
    int? id,
    required TrainingKind kind,
    required TrainingMode mode,
    required TrainingTemplate template,
    required Map<String, String> answers,
  }) async {
    final companion = TrainingSessionsCompanion(
      trainingType: Value(kind.value),
      mode: Value(mode.id),
      templateId: Value(template.id),
      status: const Value('draft'),
      answersJson: Value(jsonEncode(answers)),
      createdAt: Value(DateTime.now()),
    );

    if (id == null) {
      return db.into(db.trainingSessions).insert(companion);
    }
    await (db.update(db.trainingSessions)..where((row) => row.id.equals(id)))
        .write(companion);
    return id;
  }

  Future<void> submitTraining({
    required int id,
    required Map<String, String> answers,
    required AiFeedbackResult feedback,
  }) {
    return (db.update(db.trainingSessions)..where((row) => row.id.equals(id)))
        .write(
      TrainingSessionsCompanion(
        status: const Value('submitted'),
        answersJson: Value(jsonEncode(answers)),
        aiFeedbackJson: Value(jsonEncode(feedback.toJson())),
        nextSuggestion: Value(feedback.nextTraining),
        submittedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> saveSelfReview(int sessionId, Map<String, bool> review) {
    return (db.update(db.trainingSessions)
          ..where((row) => row.id.equals(sessionId)))
        .write(
      TrainingSessionsCompanion(
        selfReviewJson: Value(jsonEncode(review)),
      ),
    );
  }

  Stream<AiSettings> watchAiSettings() {
    return (db.select(db.appSettings)..where((row) => row.key.equals('ai')))
        .watchSingleOrNull()
        .map((row) {
      if (row == null) {
        return AiSettings.defaults;
      }
      return AiSettings.fromJson(jsonDecode(row.value) as Map<String, dynamic>);
    });
  }

  Future<AiSettings> getAiSettings() async {
    final row = await (db.select(db.appSettings)
          ..where((item) => item.key.equals('ai')))
        .getSingleOrNull();
    if (row == null) {
      return AiSettings.defaults;
    }
    return AiSettings.fromJson(jsonDecode(row.value) as Map<String, dynamic>);
  }

  Future<void> saveAiSettings(AiSettings settings) {
    return db.into(db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            key: 'ai',
            value: jsonEncode(settings.toJson()),
          ),
        );
  }

  Future<int> addError({
    int? sessionId,
    required TrainingKind kind,
    required String title,
    required String description,
    required String errorType,
    required String triggerScene,
    required String thoughtAtTheTime,
    required String betterPractice,
    required String nextReminder,
    required bool repeated,
  }) async {
    final id = await db.into(db.errorRecords).insert(
          ErrorRecordsCompanion.insert(
            sessionId: Value(sessionId),
            trainingType: kind.value,
            title: title,
            description: description,
            errorType: errorType,
            triggerScene: triggerScene,
            thoughtAtTheTime: thoughtAtTheTime,
            betterPractice: betterPractice,
            nextReminder: nextReminder,
            repeated: Value(repeated),
          ),
        );
    if (sessionId != null) {
      await (db.update(db.trainingSessions)
            ..where((row) => row.id.equals(sessionId)))
          .write(
        TrainingSessionsCompanion(
          status: const Value('completed'),
          completedAt: Value(DateTime.now()),
        ),
      );
    }
    return id;
  }

  Future<void> markErrorImproved(int id, bool improved) {
    return (db.update(db.errorRecords)..where((row) => row.id.equals(id)))
        .write(ErrorRecordsCompanion(improved: Value(improved)));
  }

  Future<int> saveDailyReview({
    required String completedTraining,
    required String outputs,
    required String exposedErrors,
    required String tomorrowFix,
  }) {
    final today = DateTime.now();
    return db.into(db.dailyReviews).insert(
          DailyReviewsCompanion.insert(
            date: DateTime(today.year, today.month, today.day),
            completedTraining: completedTraining,
            outputs: outputs,
            exposedErrors: exposedErrors,
            tomorrowFix: tomorrowFix,
          ),
        );
  }

  Future<int> saveWeeklyReview({
    required WeeklyMetrics metrics,
    required String mostValuableTraining,
    required String keepNextWeek,
    required String reduceNextWeek,
    required String focusNextWeek,
  }) {
    return db.into(db.weeklyReviews).insert(
          WeeklyReviewsCompanion.insert(
            weekStart: metrics.weekStart,
            trainingDays: Value(metrics.trainingDays),
            cognitiveCount: Value(metrics.cognitiveCount),
            communicationCount: Value(metrics.communicationCount),
            outputCount: Value(metrics.outputCount),
            errorCount: Value(metrics.errorCount),
            repeatedTop3Json: Value(jsonEncode(metrics.repeatedTop3)),
            mostValuableTraining: mostValuableTraining,
            keepNextWeek: keepNextWeek,
            reduceNextWeek: reduceNextWeek,
            focusNextWeek: focusNextWeek,
          ),
        );
  }

  Future<void> clearAll() async {
    await db.transaction(() async {
      await db.delete(db.chatMessages).go();
      await db.delete(db.chatConversations).go();
      await db.delete(db.errorRecords).go();
      await db.delete(db.trainingSessions).go();
      await db.delete(db.dailyReviews).go();
      await db.delete(db.weeklyReviews).go();
      await db.delete(db.appSettings).go();
    });
  }

  Future<String> exportJson() async {
    final sessions = await db.select(db.trainingSessions).get();
    final errors = await db.select(db.errorRecords).get();
    final dailyReviews = await db.select(db.dailyReviews).get();
    final weeklyReviews = await db.select(db.weeklyReviews).get();
    final chatConversations = await db.select(db.chatConversations).get();
    final chatMessages = await db.select(db.chatMessages).get();
    final settings = await db.select(db.appSettings).get();
    return const JsonEncoder.withIndent('  ').convert({
      'trainingSessions': sessions.map(_sessionToJson).toList(),
      'errorRecords': errors.map(_errorToJson).toList(),
      'dailyReviews': dailyReviews.map(_dailyToJson).toList(),
      'weeklyReviews': weeklyReviews.map(_weeklyToJson).toList(),
      'chatConversations': chatConversations.map(_chatConversationToJson).toList(),
      'chatMessages': chatMessages.map(_chatMessageToJson).toList(),
      'settings': settings.map((item) => item.toJson()).toList(),
    });
  }

  Future<void> importJson(String jsonText) async {
    final data = jsonDecode(jsonText) as Map<String, dynamic>;
    await clearAll();
    await db.transaction(() async {
      for (final row in (data['trainingSessions'] as List? ?? [])) {
        final item = row as Map<String, dynamic>;
        await db.into(db.trainingSessions).insert(
              TrainingSessionsCompanion.insert(
                id: Value(item['id'] as int),
                trainingType: item['trainingType'] as String,
                mode: item['mode'] as String,
                templateId: item['templateId'] as String,
                status: Value(item['status'] as String? ?? 'draft'),
                answersJson: Value(item['answersJson'] as String? ?? '{}'),
                selfReviewJson:
                    Value(item['selfReviewJson'] as String? ?? '{}'),
                aiFeedbackJson:
                    Value(item['aiFeedbackJson'] as String? ?? '{}'),
                nextSuggestion: Value(item['nextSuggestion'] as String? ?? ''),
                createdAt: Value(DateTime.parse(item['createdAt'] as String)),
                submittedAt: Value(_parseNullableDate(item['submittedAt'])),
                completedAt: Value(_parseNullableDate(item['completedAt'])),
              ),
            );
      }
      for (final row in (data['errorRecords'] as List? ?? [])) {
        final item = row as Map<String, dynamic>;
        await db.into(db.errorRecords).insert(
              ErrorRecordsCompanion.insert(
                id: Value(item['id'] as int),
                sessionId: Value(item['sessionId'] as int?),
                date: Value(DateTime.parse(item['date'] as String)),
                trainingType: item['trainingType'] as String,
                title: item['title'] as String,
                description: item['description'] as String,
                errorType: item['errorType'] as String,
                triggerScene: item['triggerScene'] as String,
                thoughtAtTheTime: item['thoughtAtTheTime'] as String,
                betterPractice: item['betterPractice'] as String,
                nextReminder: item['nextReminder'] as String,
                repeated: Value(item['repeated'] as bool? ?? false),
                improved: Value(item['improved'] as bool? ?? false),
              ),
            );
      }
      for (final row in (data['dailyReviews'] as List? ?? [])) {
        final item = row as Map<String, dynamic>;
        await db.into(db.dailyReviews).insert(
              DailyReviewsCompanion.insert(
                id: Value(item['id'] as int),
                date: DateTime.parse(item['date'] as String),
                completedTraining: item['completedTraining'] as String,
                outputs: item['outputs'] as String,
                exposedErrors: item['exposedErrors'] as String,
                tomorrowFix: item['tomorrowFix'] as String,
                createdAt: Value(DateTime.parse(item['createdAt'] as String)),
              ),
            );
      }
      for (final row in (data['weeklyReviews'] as List? ?? [])) {
        final item = row as Map<String, dynamic>;
        await db.into(db.weeklyReviews).insert(
              WeeklyReviewsCompanion.insert(
                id: Value(item['id'] as int),
                weekStart: DateTime.parse(item['weekStart'] as String),
                trainingDays: Value(item['trainingDays'] as int? ?? 0),
                cognitiveCount: Value(item['cognitiveCount'] as int? ?? 0),
                communicationCount:
                    Value(item['communicationCount'] as int? ?? 0),
                outputCount: Value(item['outputCount'] as int? ?? 0),
                errorCount: Value(item['errorCount'] as int? ?? 0),
                repeatedTop3Json:
                    Value(item['repeatedTop3Json'] as String? ?? '[]'),
                mostValuableTraining:
                    item['mostValuableTraining'] as String? ?? '',
                keepNextWeek: item['keepNextWeek'] as String? ?? '',
                reduceNextWeek: item['reduceNextWeek'] as String? ?? '',
                focusNextWeek: item['focusNextWeek'] as String? ?? '',
                createdAt: Value(DateTime.parse(item['createdAt'] as String)),
              ),
            );
      }
      for (final row in (data['chatConversations'] as List? ?? [])) {
        final item = row as Map<String, dynamic>;
        await db.into(db.chatConversations).insert(
              ChatConversationsCompanion.insert(
                id: Value(item['id'] as int),
                title: item['title'] as String? ?? '未命名对话',
                createdAt: Value(DateTime.parse(item['createdAt'] as String)),
                updatedAt: Value(DateTime.parse(item['updatedAt'] as String)),
                pinnedContextJson:
                    Value(item['pinnedContextJson'] as String? ?? '{}'),
              ),
            );
      }
      for (final row in (data['chatMessages'] as List? ?? [])) {
        final item = row as Map<String, dynamic>;
        await db.into(db.chatMessages).insert(
              ChatMessagesCompanion.insert(
                id: Value(item['id'] as int),
                conversationId: item['conversationId'] as int,
                role: item['role'] as String,
                content: item['content'] as String,
                createdAt: Value(DateTime.parse(item['createdAt'] as String)),
                status: Value(item['status'] as String? ?? 'sent'),
                metadataJson: Value(item['metadataJson'] as String? ?? '{}'),
              ),
            );
      }
    });
  }
}

class WeeklyMetrics {
  const WeeklyMetrics({
    required this.weekStart,
    required this.trainingDays,
    required this.cognitiveCount,
    required this.communicationCount,
    required this.outputCount,
    required this.errorCount,
    required this.repeatedTop3,
  });

  final DateTime weekStart;
  final int trainingDays;
  final int cognitiveCount;
  final int communicationCount;
  final int outputCount;
  final int errorCount;
  final List<String> repeatedTop3;
}

WeeklyMetrics calculateWeeklyMetrics(
  List<TrainingSession> sessions,
  List<ErrorRecord> errors,
) {
  final now = DateTime.now();
  final weekStart = DateTime(now.year, now.month, now.day)
      .subtract(Duration(days: now.weekday - 1));
  final weekSessions = sessions
      .where((item) =>
          item.createdAt.isAfter(weekStart.subtract(const Duration(seconds: 1))) &&
          item.status != 'draft')
      .toList();
  final weekErrors = errors
      .where((item) =>
          item.date.isAfter(weekStart.subtract(const Duration(seconds: 1))))
      .toList();
  final days = weekSessions
      .map((item) => DateTime(item.createdAt.year, item.createdAt.month,
          item.createdAt.day).toIso8601String())
      .toSet();
  final counts = <String, int>{};
  for (final error in weekErrors.where((item) => item.repeated)) {
    counts[error.errorType] = (counts[error.errorType] ?? 0) + 1;
  }
  final top = counts.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));

  return WeeklyMetrics(
    weekStart: weekStart,
    trainingDays: days.length,
    cognitiveCount: weekSessions
        .where((item) => item.trainingType == TrainingKind.cognitive.value)
        .length,
    communicationCount: weekSessions
        .where((item) => item.trainingType == TrainingKind.communication.value)
        .length,
    outputCount: weekSessions.length,
    errorCount: weekErrors.length,
    repeatedTop3: top.take(3).map((item) => item.key).toList(),
  );
}

Map<String, Object?> _sessionToJson(TrainingSession item) => {
      'id': item.id,
      'trainingType': item.trainingType,
      'mode': item.mode,
      'templateId': item.templateId,
      'status': item.status,
      'answersJson': item.answersJson,
      'selfReviewJson': item.selfReviewJson,
      'aiFeedbackJson': item.aiFeedbackJson,
      'nextSuggestion': item.nextSuggestion,
      'createdAt': item.createdAt.toIso8601String(),
      'submittedAt': item.submittedAt?.toIso8601String(),
      'completedAt': item.completedAt?.toIso8601String(),
    };

Map<String, Object?> _errorToJson(ErrorRecord item) => {
      'id': item.id,
      'sessionId': item.sessionId,
      'date': item.date.toIso8601String(),
      'trainingType': item.trainingType,
      'title': item.title,
      'description': item.description,
      'errorType': item.errorType,
      'triggerScene': item.triggerScene,
      'thoughtAtTheTime': item.thoughtAtTheTime,
      'betterPractice': item.betterPractice,
      'nextReminder': item.nextReminder,
      'repeated': item.repeated,
      'improved': item.improved,
    };

Map<String, Object?> _dailyToJson(DailyReview item) => {
      'id': item.id,
      'date': item.date.toIso8601String(),
      'completedTraining': item.completedTraining,
      'outputs': item.outputs,
      'exposedErrors': item.exposedErrors,
      'tomorrowFix': item.tomorrowFix,
      'createdAt': item.createdAt.toIso8601String(),
    };

Map<String, Object?> _weeklyToJson(WeeklyReview item) => {
      'id': item.id,
      'weekStart': item.weekStart.toIso8601String(),
      'trainingDays': item.trainingDays,
      'cognitiveCount': item.cognitiveCount,
      'communicationCount': item.communicationCount,
      'outputCount': item.outputCount,
      'errorCount': item.errorCount,
      'repeatedTop3Json': item.repeatedTop3Json,
      'mostValuableTraining': item.mostValuableTraining,
      'keepNextWeek': item.keepNextWeek,
      'reduceNextWeek': item.reduceNextWeek,
      'focusNextWeek': item.focusNextWeek,
      'createdAt': item.createdAt.toIso8601String(),
    };

Map<String, Object?> _chatConversationToJson(ChatConversation item) => {
      'id': item.id,
      'title': item.title,
      'createdAt': item.createdAt.toIso8601String(),
      'updatedAt': item.updatedAt.toIso8601String(),
      'pinnedContextJson': item.pinnedContextJson,
    };

Map<String, Object?> _chatMessageToJson(ChatMessage item) => {
      'id': item.id,
      'conversationId': item.conversationId,
      'role': item.role,
      'content': item.content,
      'createdAt': item.createdAt.toIso8601String(),
      'status': item.status,
      'metadataJson': item.metadataJson,
    };

DateTime? _parseNullableDate(Object? value) {
  if (value == null || value.toString().isEmpty) {
    return null;
  }
  return DateTime.parse(value.toString());
}
