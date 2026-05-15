import 'dart:convert';

import '../data/app_database.dart';
import 'training_content.dart';

class AiFeedbackResult {
  const AiFeedbackResult({
    required this.effective,
    required this.mainProblem,
    required this.suggestion,
    required this.nextTraining,
  });

  final String effective;
  final String mainProblem;
  final String suggestion;
  final String nextTraining;

  Map<String, String> toJson() => {
        'effective': effective,
        'mainProblem': mainProblem,
        'suggestion': suggestion,
        'nextTraining': nextTraining,
      };

  static AiFeedbackResult fromJson(String jsonText) {
    if (jsonText.isEmpty) {
      return empty;
    }
    final data = jsonDecode(jsonText) as Map<String, dynamic>;
    return AiFeedbackResult(
      effective: data['effective']?.toString() ?? '',
      mainProblem: data['mainProblem']?.toString() ?? '',
      suggestion: data['suggestion']?.toString() ?? '',
      nextTraining: data['nextTraining']?.toString() ?? '',
    );
  }

  static const empty = AiFeedbackResult(
    effective: '',
    mainProblem: '',
    suggestion: '',
    nextTraining: '',
  );
}

abstract class AiFeedbackService {
  Future<AiFeedbackResult> generate(
    TrainingSession session,
    List<ErrorRecord> recentErrors,
  );
}

class LocalAiFeedbackService implements AiFeedbackService {
  @override
  Future<AiFeedbackResult> generate(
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

    return AiFeedbackResult(
      effective: '你完成了 $answeredCount 个有效回答，已经产生了可检查的训练输出。',
      mainProblem: mainProblem,
      suggestion: suggestion,
      nextTraining: nextTraining,
    );
  }
}
