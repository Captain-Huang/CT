import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../data/app_database.dart';
import 'training_content.dart';

class AiSettings {
  const AiSettings({
    required this.enabled,
    required this.provider,
    required this.baseUrl,
    required this.model,
    required this.timeoutSeconds,
    required this.sendRecentErrors,
  });

  final bool enabled;
  final String provider;
  final String baseUrl;
  final String model;
  final int timeoutSeconds;
  final bool sendRecentErrors;

  static const defaults = AiSettings(
    enabled: false,
    provider: 'openai',
    baseUrl: 'https://api.openai.com/v1',
    model: 'gpt-4.1-mini',
    timeoutSeconds: 30,
    sendRecentErrors: true,
  );

  Map<String, dynamic> toJson() => {
        'enabled': enabled,
        'provider': provider,
        'baseUrl': baseUrl,
        'model': model,
        'timeoutSeconds': timeoutSeconds,
        'sendRecentErrors': sendRecentErrors,
      };

  static AiSettings fromJson(Map<String, dynamic> json) {
    return AiSettings(
      enabled: json['enabled'] as bool? ?? defaults.enabled,
      provider: json['provider']?.toString() ?? defaults.provider,
      baseUrl: json['baseUrl']?.toString() ?? defaults.baseUrl,
      model: json['model']?.toString() ?? defaults.model,
      timeoutSeconds: json['timeoutSeconds'] as int? ?? defaults.timeoutSeconds,
      sendRecentErrors:
          json['sendRecentErrors'] as bool? ?? defaults.sendRecentErrors,
    );
  }
}

class AiErrorDraft {
  const AiErrorDraft({
    required this.title,
    required this.description,
    required this.errorType,
    required this.triggerScene,
    required this.thoughtAtTheTime,
    required this.betterPractice,
    required this.nextReminder,
    required this.repeated,
  });

  final String title;
  final String description;
  final String errorType;
  final String triggerScene;
  final String thoughtAtTheTime;
  final String betterPractice;
  final String nextReminder;
  final bool repeated;

  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
        'errorType': errorType,
        'triggerScene': triggerScene,
        'thoughtAtTheTime': thoughtAtTheTime,
        'betterPractice': betterPractice,
        'nextReminder': nextReminder,
        'repeated': repeated,
      };

  static AiErrorDraft fromJson(Map<String, dynamic> json) {
    return AiErrorDraft(
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      errorType: json['errorType']?.toString() ?? '',
      triggerScene: json['triggerScene']?.toString() ?? '',
      thoughtAtTheTime: json['thoughtAtTheTime']?.toString() ?? '',
      betterPractice: json['betterPractice']?.toString() ?? '',
      nextReminder: json['nextReminder']?.toString() ?? '',
      repeated: json['repeated'] as bool? ?? false,
    );
  }

  AiErrorDraft normalized(TrainingKind kind) {
    final types = errorTypesForKind(kind);
    return AiErrorDraft(
      title: title.isEmpty ? '本次训练暴露的问题' : title,
      description: description,
      errorType: types.contains(errorType) ? errorType : types.first,
      triggerScene: triggerScene,
      thoughtAtTheTime: thoughtAtTheTime,
      betterPractice: betterPractice,
      nextReminder: nextReminder,
      repeated: repeated,
    );
  }
}

class AiCoachResult {
  const AiCoachResult({
    required this.effective,
    required this.mainProblem,
    required this.suggestion,
    required this.nextTraining,
    this.errorDrafts = const [],
    this.followUpQuestions = const [],
    this.dailyReviewSummary = '',
    this.weeklyReviewSummary = '',
    this.source = 'local',
    this.warning = '',
  });

  final String effective;
  final String mainProblem;
  final String suggestion;
  final String nextTraining;
  final List<AiErrorDraft> errorDrafts;
  final List<String> followUpQuestions;
  final String dailyReviewSummary;
  final String weeklyReviewSummary;
  final String source;
  final String warning;

  Map<String, dynamic> toJson() => {
        'schemaVersion': 2,
        'effective': effective,
        'mainProblem': mainProblem,
        'suggestion': suggestion,
        'nextTraining': nextTraining,
        'errorDrafts': errorDrafts.map((draft) => draft.toJson()).toList(),
        'followUpQuestions': followUpQuestions,
        'dailyReviewSummary': dailyReviewSummary,
        'weeklyReviewSummary': weeklyReviewSummary,
        'source': source,
        'warning': warning,
      };

  static AiCoachResult fromJson(String jsonText) {
    if (jsonText.isEmpty || jsonText == '{}') {
      return empty;
    }
    final data = jsonDecode(jsonText) as Map<String, dynamic>;
    return fromMap(data);
  }

  static AiCoachResult fromMap(Map<String, dynamic> data) {
    final drafts = (data['errorDrafts'] as List? ?? [])
        .whereType<Map>()
        .map((item) => AiErrorDraft.fromJson(Map<String, dynamic>.from(item)))
        .toList();
    return AiCoachResult(
      effective: data['effective']?.toString() ?? '',
      mainProblem: data['mainProblem']?.toString() ?? '',
      suggestion: data['suggestion']?.toString() ?? '',
      nextTraining: data['nextTraining']?.toString() ?? '',
      errorDrafts: drafts,
      followUpQuestions: (data['followUpQuestions'] as List? ?? [])
          .map((item) => item.toString())
          .where((item) => item.isNotEmpty)
          .toList(),
      dailyReviewSummary: data['dailyReviewSummary']?.toString() ?? '',
      weeklyReviewSummary: data['weeklyReviewSummary']?.toString() ?? '',
      source: data['source']?.toString() ?? 'ai',
      warning: data['warning']?.toString() ?? '',
    );
  }

  AiCoachResult copyWith({
    List<AiErrorDraft>? errorDrafts,
    List<String>? followUpQuestions,
    String? dailyReviewSummary,
    String? weeklyReviewSummary,
    String? source,
    String? warning,
  }) {
    return AiCoachResult(
      effective: effective,
      mainProblem: mainProblem,
      suggestion: suggestion,
      nextTraining: nextTraining,
      errorDrafts: errorDrafts ?? this.errorDrafts,
      followUpQuestions: followUpQuestions ?? this.followUpQuestions,
      dailyReviewSummary: dailyReviewSummary ?? this.dailyReviewSummary,
      weeklyReviewSummary: weeklyReviewSummary ?? this.weeklyReviewSummary,
      source: source ?? this.source,
      warning: warning ?? this.warning,
    );
  }

  static const empty = AiCoachResult(
    effective: '',
    mainProblem: '',
    suggestion: '',
    nextTraining: '',
  );
}

typedef AiFeedbackResult = AiCoachResult;

abstract class AiCoachService {
  Future<AiCoachResult> generateFeedback(
    TrainingSession session,
    List<ErrorRecord> recentErrors,
  );

  Future<List<String>> generateFollowUps(
    TrainingTemplate template,
    Map<String, String> answers,
  );

  Future<List<AiErrorDraft>> draftErrors(
    TrainingSession session,
    AiCoachResult feedback,
  );

  Future<String> recommendNextTraining(
    List<TrainingSession> recentSessions,
    List<ErrorRecord> recentErrors,
  );

  Future<String> summarizeDailyReview(
    List<TrainingSession> todaySessions,
    List<ErrorRecord> todayErrors,
  );

  Future<String> summarizeWeeklyReview(
    List<TrainingSession> weekSessions,
    List<ErrorRecord> weekErrors,
  );

  Future<String> sendChatMessage({
    required List<ChatMessage> messages,
    required Map<String, dynamic> context,
  });
}

abstract class AiFeedbackService extends AiCoachService {}

class LocalAiFeedbackService implements AiFeedbackService {
  @override
  Future<AiCoachResult> generateFeedback(
    TrainingSession session,
    List<ErrorRecord> recentErrors,
  ) async {
    final answers = jsonDecode(session.answersJson) as Map<String, dynamic>;
    final template = templateById(session.templateId);
    final answeredCount = answers.values
        .where((value) => value.toString().trim().isNotEmpty)
        .length;
    final shortAnswers = answers.values
        .map((value) => value.toString().trim())
        .where((value) => value.isNotEmpty && value.length < 18)
        .length;
    final hasAction = answers.values.any((value) {
      final text = value.toString();
      return text.contains('下一步') ||
          text.contains('明天') ||
          text.contains('先') ||
          text.contains('行动') ||
          text.contains('验证');
    });
    final repeatedHint = recentErrors
        .where((error) => error.repeated)
        .map((error) => error.errorType)
        .take(2)
        .join('、');

    final mainProblem = shortAnswers >= 2
        ? '有些回答还停留在标签层面，缺少事实、例子或判断依据。'
        : !hasAction
            ? '这次输出还没有形成明确的下一步动作，训练容易停在分析阶段。'
            : '整体结构成立，但仍需要把关键判断写得更具体，避免只保留结论。';

    final suggestion = template.kind == TrainingKind.communication
        ? '把最关键的一句话改写成「事实 + 影响 + 请求」三段式，再检查对方是否容易防御。'
        : '补一条可验证的证据，并把下一步缩小到 24 小时内能完成的动作。';

    final nextTraining = repeatedHint.isEmpty
        ? '下次继续围绕「${template.abilityPoint}」训练，重点检查是否有具体输出。'
        : '下次优先修正重复错误：$repeatedHint，并在训练结束后记录是否再次出现。';

    final draftType = _pickDraftType(template.kind, mainProblem);
    return AiCoachResult(
      effective: '你完成了 $answeredCount 个有效回答，已经产生了可检查的训练输出。',
      mainProblem: mainProblem,
      suggestion: suggestion,
      nextTraining: nextTraining,
      errorDrafts: [
        AiErrorDraft(
          title: draftType,
          description: mainProblem,
          errorType: draftType,
          triggerScene: template.title,
          thoughtAtTheTime: '我可能把输出写得过快，没有补足关键依据。',
          betterPractice: suggestion,
          nextReminder: nextTraining,
          repeated: recentErrors.any((error) => error.errorType == draftType),
        ),
      ],
      followUpQuestions: await generateFollowUps(template, {
        for (final entry in answers.entries) entry.key: entry.value.toString(),
      }),
      source: 'local',
    );
  }

  @override
  Future<List<String>> generateFollowUps(
    TrainingTemplate template,
    Map<String, String> answers,
  ) async {
    final emptyFields = template.fields
        .where((field) => (answers[field] ?? '').trim().isEmpty)
        .take(2)
        .toList();
    if (emptyFields.isNotEmpty) {
      return emptyFields.map((field) => '补充回答：$field').toList();
    }
    return template.kind == TrainingKind.communication
        ? ['这句话如果对方误解，最可能误解成什么？', '你希望对方下一步具体做什么？']
        : ['这个判断依据来自事实、推测还是感受？', '最小下一步能否在 24 小时内完成？'];
  }

  @override
  Future<List<AiErrorDraft>> draftErrors(
    TrainingSession session,
    AiCoachResult feedback,
  ) async {
    if (feedback.errorDrafts.isNotEmpty) {
      final kind = TrainingKind.fromValue(session.trainingType);
      return feedback.errorDrafts.map((draft) => draft.normalized(kind)).toList();
    }
    return [(
      await generateFeedback(session, const [])
    ).errorDrafts.first];
  }

  @override
  Future<String> recommendNextTraining(
    List<TrainingSession> recentSessions,
    List<ErrorRecord> recentErrors,
  ) async {
    final openErrors = recentErrors.where((error) => !error.improved).toList();
    if (openErrors.isEmpty) {
      return '建议今天做一次「表达改写」或「问题拆解」，保持小输出习惯。';
    }
    final error = openErrors.first;
    final ability = abilityForErrorType(error.errorType);
    return '建议今天围绕「$ability」训练，优先修正「${error.errorType}」：${error.nextReminder}';
  }

  @override
  Future<String> summarizeDailyReview(
    List<TrainingSession> todaySessions,
    List<ErrorRecord> todayErrors,
  ) async {
    return '今天完成 ${todaySessions.length} 次训练，记录 ${todayErrors.length} 个错误。复盘重点：把明天要修正的问题写成一个可执行动作。';
  }

  @override
  Future<String> summarizeWeeklyReview(
    List<TrainingSession> weekSessions,
    List<ErrorRecord> weekErrors,
  ) async {
    final counts = <String, int>{};
    for (final error in weekErrors.where((item) => item.repeated)) {
      counts[error.errorType] = (counts[error.errorType] ?? 0) + 1;
    }
    final topList = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final top =
        topList.isEmpty ? '暂无重复错误' : topList.take(3).map((e) => e.key).join('、');
    return '本周完成 ${weekSessions.length} 次训练，记录 ${weekErrors.length} 个错误。重复错误集中在：$top。下周选择一个能力点连续修正。';
  }

  @override
  Future<String> sendChatMessage({
    required List<ChatMessage> messages,
    required Map<String, dynamic> context,
  }) async {
    throw const AiCoachException('AI 对话需要在设置页启用真实 AI 并填写 API Key。');
  }

  String _pickDraftType(TrainingKind kind, String problem) {
    if (kind == TrainingKind.communication) {
      if (problem.contains('行动')) return '没有推动下一步';
      if (problem.contains('具体')) return '表达模糊';
      return '结论不清';
    }
    if (problem.contains('证据') || problem.contains('依据')) return '缺少证据';
    if (problem.contains('行动')) return '行动过大';
    return '复盘太空泛';
  }
}

class OpenAiCoachService implements AiCoachService {
  OpenAiCoachService({
    required this.settings,
    required this.apiKey,
    http.Client? client,
  }) : _client = client ?? http.Client();

  final AiSettings settings;
  final String apiKey;
  final http.Client _client;

  @override
  Future<AiCoachResult> generateFeedback(
    TrainingSession session,
    List<ErrorRecord> recentErrors,
  ) async {
    final kind = TrainingKind.fromValue(session.trainingType);
    final template = templateById(session.templateId);
    final data = await _requestJson(
      schemaName: 'mindloop_feedback',
      schema: _feedbackSchema,
      task: 'generate_feedback',
      payload: {
        'trainingType': kind.label,
        'mode': modeById(session.mode).label,
        'template': template.title,
        'abilityPoint': template.abilityPoint,
        'answers': jsonDecode(session.answersJson),
        'recentErrors': settings.sendRecentErrors
            ? recentErrors.take(8).map(_errorSummary).toList()
            : [],
        'allowedErrorTypes': errorTypesForKind(kind),
      },
    );
    final result = AiCoachResult.fromMap(data);
    return result.copyWith(
      errorDrafts: result.errorDrafts.map((draft) => draft.normalized(kind)).toList(),
      source: 'openai',
    );
  }

  @override
  Future<List<String>> generateFollowUps(
    TrainingTemplate template,
    Map<String, String> answers,
  ) async {
    final data = await _requestJson(
      schemaName: 'mindloop_followups',
      schema: _followUpsSchema,
      task: 'generate_followups',
      payload: {
        'trainingType': template.kind.label,
        'template': template.title,
        'fields': template.fields,
        'answers': answers,
      },
    );
    return (data['followUpQuestions'] as List? ?? [])
        .map((item) => item.toString())
        .where((item) => item.isNotEmpty)
        .take(3)
        .toList();
  }

  @override
  Future<List<AiErrorDraft>> draftErrors(
    TrainingSession session,
    AiCoachResult feedback,
  ) async {
    if (feedback.errorDrafts.isNotEmpty) {
      final kind = TrainingKind.fromValue(session.trainingType);
      return feedback.errorDrafts.map((draft) => draft.normalized(kind)).toList();
    }
    return (await generateFeedback(session, const [])).errorDrafts;
  }

  @override
  Future<String> recommendNextTraining(
    List<TrainingSession> recentSessions,
    List<ErrorRecord> recentErrors,
  ) async {
    final data = await _requestJson(
      schemaName: 'mindloop_recommendation',
      schema: _summarySchema('recommendation'),
      task: 'recommend_next_training',
      payload: {
        'recentSessions': recentSessions.take(8).map(_sessionSummary).toList(),
        'recentErrors': settings.sendRecentErrors
            ? recentErrors.take(12).map(_errorSummary).toList()
            : [],
        'thirtyDayPlan': thirtyDayPlan,
      },
    );
    return data['recommendation']?.toString() ?? '';
  }

  @override
  Future<String> summarizeDailyReview(
    List<TrainingSession> todaySessions,
    List<ErrorRecord> todayErrors,
  ) async {
    final data = await _requestJson(
      schemaName: 'mindloop_daily_summary',
      schema: _summarySchema('summary'),
      task: 'summarize_daily_review',
      payload: {
        'todaySessions': todaySessions.map(_sessionSummary).toList(),
        'todayErrors': settings.sendRecentErrors
            ? todayErrors.map(_errorSummary).toList()
            : [],
      },
    );
    return data['summary']?.toString() ?? '';
  }

  @override
  Future<String> summarizeWeeklyReview(
    List<TrainingSession> weekSessions,
    List<ErrorRecord> weekErrors,
  ) async {
    final data = await _requestJson(
      schemaName: 'mindloop_weekly_summary',
      schema: _summarySchema('summary'),
      task: 'summarize_weekly_review',
      payload: {
        'weekSessions': weekSessions.map(_sessionSummary).toList(),
        'weekErrors':
            settings.sendRecentErrors ? weekErrors.map(_errorSummary).toList() : [],
      },
    );
    return data['summary']?.toString() ?? '';
  }

  @override
  Future<String> sendChatMessage({
    required List<ChatMessage> messages,
    required Map<String, dynamic> context,
  }) async {
    final recentMessages = messages.length > 24
        ? messages.skip(messages.length - 24).toList()
        : messages;
    final input = <Map<String, String>>[
      {'role': 'system', 'content': _chatSystemPrompt},
      if (context.isNotEmpty)
        {
          'role': 'user',
          'content': '以下是用户允许带入的 MindLoop 上下文摘要：${jsonEncode(context)}',
        },
      for (final message in recentMessages)
        {
          'role': message.role == 'assistant' ? 'assistant' : 'user',
          'content': message.content,
        },
    ];
    return _requestText(input: input);
  }

  Future<Map<String, dynamic>> _requestJson({
    required String schemaName,
    required Map<String, dynamic> schema,
    required String task,
    required Map<String, dynamic> payload,
  }) async {
    final uri = Uri.parse('${settings.baseUrl.replaceAll(RegExp(r'/+$'), '')}/responses');
    final response = await _client
        .post(
          uri,
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'model': settings.model,
            'input': [
              {'role': 'system', 'content': _systemPrompt},
              {
                'role': 'user',
                'content': jsonEncode({'task': task, 'payload': payload}),
              },
            ],
            'text': {
              'format': {
                'type': 'json_schema',
                'name': schemaName,
                'schema': schema,
                'strict': true,
              },
            },
          }),
        )
        .timeout(Duration(seconds: settings.timeoutSeconds));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw AiCoachException('AI 请求失败：HTTP ${response.statusCode} ${response.body}');
    }
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final text = _extractOutputText(decoded);
    if (text.isEmpty) {
      throw const AiCoachException('AI 响应为空');
    }
    try {
      return jsonDecode(text) as Map<String, dynamic>;
    } catch (_) {
      throw AiCoachException('AI 没有返回可解析的 JSON：$text');
    }
  }

  Future<String> _requestText({
    required List<Map<String, String>> input,
  }) async {
    final uri = Uri.parse('${settings.baseUrl.replaceAll(RegExp(r'/+$'), '')}/responses');
    final response = await _client
        .post(
          uri,
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'model': settings.model,
            'input': input,
          }),
        )
        .timeout(Duration(seconds: settings.timeoutSeconds));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw AiCoachException('AI 请求失败：HTTP ${response.statusCode} ${response.body}');
    }
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final text = _extractOutputText(decoded);
    if (text.isEmpty) {
      throw const AiCoachException('AI 响应为空');
    }
    return text;
  }

  String _extractOutputText(Map<String, dynamic> response) {
    final direct = response['output_text']?.toString();
    if (direct != null && direct.isNotEmpty) return direct;
    final output = response['output'] as List? ?? [];
    for (final item in output.whereType<Map>()) {
      final content = item['content'] as List? ?? [];
      for (final part in content.whereType<Map>()) {
        final text = part['text']?.toString();
        if (text != null && text.isNotEmpty) return text;
      }
    }
    return '';
  }

  Map<String, dynamic> _sessionSummary(TrainingSession session) => {
        'trainingType': TrainingKind.fromValue(session.trainingType).label,
        'template': templateById(session.templateId).title,
        'status': session.status,
        'createdAt': session.createdAt.toIso8601String(),
      };

  Map<String, dynamic> _errorSummary(ErrorRecord error) => {
        'trainingType': TrainingKind.fromValue(error.trainingType).label,
        'title': error.title,
        'errorType': error.errorType,
        'repeated': error.repeated,
        'improved': error.improved,
        'nextReminder': error.nextReminder,
      };
}

class ResilientAiCoachService implements AiCoachService {
  const ResilientAiCoachService({
    required this.primary,
    required this.fallback,
  });

  final AiCoachService primary;
  final AiCoachService fallback;

  @override
  Future<AiCoachResult> generateFeedback(
    TrainingSession session,
    List<ErrorRecord> recentErrors,
  ) async {
    try {
      return await primary.generateFeedback(session, recentErrors);
    } catch (error) {
      final local = await fallback.generateFeedback(session, recentErrors);
      return local.copyWith(
        warning: '真实 AI 暂不可用，已使用本地模拟反馈。原因：$error',
      );
    }
  }

  @override
  Future<List<String>> generateFollowUps(
    TrainingTemplate template,
    Map<String, String> answers,
  ) async {
    try {
      return await primary.generateFollowUps(template, answers);
    } catch (_) {
      return fallback.generateFollowUps(template, answers);
    }
  }

  @override
  Future<List<AiErrorDraft>> draftErrors(
    TrainingSession session,
    AiCoachResult feedback,
  ) async {
    try {
      return await primary.draftErrors(session, feedback);
    } catch (_) {
      return fallback.draftErrors(session, feedback);
    }
  }

  @override
  Future<String> recommendNextTraining(
    List<TrainingSession> recentSessions,
    List<ErrorRecord> recentErrors,
  ) async {
    try {
      return await primary.recommendNextTraining(recentSessions, recentErrors);
    } catch (error) {
      final local = await fallback.recommendNextTraining(recentSessions, recentErrors);
      return '$local\n\n真实 AI 暂不可用，已使用本地建议。原因：$error';
    }
  }

  @override
  Future<String> summarizeDailyReview(
    List<TrainingSession> todaySessions,
    List<ErrorRecord> todayErrors,
  ) async {
    try {
      return await primary.summarizeDailyReview(todaySessions, todayErrors);
    } catch (_) {
      return fallback.summarizeDailyReview(todaySessions, todayErrors);
    }
  }

  @override
  Future<String> summarizeWeeklyReview(
    List<TrainingSession> weekSessions,
    List<ErrorRecord> weekErrors,
  ) async {
    try {
      return await primary.summarizeWeeklyReview(weekSessions, weekErrors);
    } catch (_) {
      return fallback.summarizeWeeklyReview(weekSessions, weekErrors);
    }
  }

  @override
  Future<String> sendChatMessage({
    required List<ChatMessage> messages,
    required Map<String, dynamic> context,
  }) async {
    return primary.sendChatMessage(messages: messages, context: context);
  }
}

class AiCoachException implements Exception {
  const AiCoachException(this.message);

  final String message;

  @override
  String toString() => message;
}

const _systemPrompt = '''
你是 MindLoop 内置的「严格但务实的训练教练」。
只服务认知训练和沟通训练，不推荐课程、社区、排行榜、积分、编程训练或英语训练。
反馈要直接、具体、不羞辱用户、不空泛鼓励。每次只指出 1-3 个关键问题。
必须给可执行修改建议。输出必须严格符合 JSON Schema。
''';

const _chatSystemPrompt = '''
你是 MindLoop 的「认知与沟通训练教练」，不是泛聊天助手。
你可以帮助用户拆解问题、改写表达、准备困难沟通、复盘错误、生成训练任务、总结重复模式。
回复要直接、具体、务实，不羞辱用户，不空泛鼓励。
不要推荐编程训练、英语训练、课程系统、社区、排行榜或积分玩法。
如果用户只是倾诉，先帮他把问题转成可训练、可输出、可修正的形式。
''';

const _feedbackSchema = {
  'type': 'object',
  'additionalProperties': false,
  'properties': {
    'effective': {'type': 'string'},
    'mainProblem': {'type': 'string'},
    'suggestion': {'type': 'string'},
    'nextTraining': {'type': 'string'},
    'errorDrafts': {
      'type': 'array',
      'maxItems': 3,
      'items': {
        'type': 'object',
        'additionalProperties': false,
        'properties': {
          'title': {'type': 'string'},
          'description': {'type': 'string'},
          'errorType': {'type': 'string'},
          'triggerScene': {'type': 'string'},
          'thoughtAtTheTime': {'type': 'string'},
          'betterPractice': {'type': 'string'},
          'nextReminder': {'type': 'string'},
          'repeated': {'type': 'boolean'},
        },
        'required': [
          'title',
          'description',
          'errorType',
          'triggerScene',
          'thoughtAtTheTime',
          'betterPractice',
          'nextReminder',
          'repeated',
        ],
      },
    },
    'followUpQuestions': {
      'type': 'array',
      'maxItems': 3,
      'items': {'type': 'string'},
    },
    'dailyReviewSummary': {'type': 'string'},
    'weeklyReviewSummary': {'type': 'string'},
  },
  'required': [
    'effective',
    'mainProblem',
    'suggestion',
    'nextTraining',
    'errorDrafts',
    'followUpQuestions',
    'dailyReviewSummary',
    'weeklyReviewSummary',
  ],
};

const _followUpsSchema = {
  'type': 'object',
  'additionalProperties': false,
  'properties': {
    'followUpQuestions': {
      'type': 'array',
      'maxItems': 3,
      'items': {'type': 'string'},
    },
  },
  'required': ['followUpQuestions'],
};

Map<String, dynamic> _summarySchema(String fieldName) => {
      'type': 'object',
      'additionalProperties': false,
      'properties': {
        fieldName: {'type': 'string'},
      },
      'required': [fieldName],
    };
