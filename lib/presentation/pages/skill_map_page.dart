import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/training_content.dart';
import '../providers.dart';
import '../widgets/common.dart';

class SkillMapPage extends ConsumerWidget {
  const SkillMapPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessions = ref.watch(sessionsProvider).maybeWhen(
          data: (items) => items,
          orElse: () => [],
        );
    final errors = ref.watch(errorsProvider).maybeWhen(
          data: (items) => items,
          orElse: () => [],
        );
    final trained = <String, int>{};
    final errorCounts = <String, int>{};

    for (final session in sessions.where((item) => item.status != 'draft')) {
      final ability = templateById(session.templateId).abilityPoint;
      trained[ability] = (trained[ability] ?? 0) + 1;
    }
    for (final error in errors) {
      final ability = abilityForErrorType(error.errorType);
      errorCounts[ability] = (errorCounts[ability] ?? 0) + 1;
    }

    return PageScaffold(
      title: '能力地图',
      child: ListView(
        children: [
          InfoPanel(
            title: '认知能力',
            icon: Icons.psychology_outlined,
            child: Column(
              children: [
                for (final ability in cognitiveAbilityPoints)
                  _AbilityRow(
                    ability: ability,
                    trained: trained[ability] ?? 0,
                    errors: errorCounts[ability] ?? 0,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          InfoPanel(
            title: '沟通能力',
            icon: Icons.forum_outlined,
            child: Column(
              children: [
                for (final ability in communicationAbilityPoints)
                  _AbilityRow(
                    ability: ability,
                    trained: trained[ability] ?? 0,
                    errors: errorCounts[ability] ?? 0,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          InfoPanel(
            title: '最近集中点',
            icon: Icons.center_focus_strong_outlined,
            child: _FocusSummary(trained: trained, errors: errorCounts),
          ),
        ],
      ),
    );
  }
}

class _AbilityRow extends StatelessWidget {
  const _AbilityRow({
    required this.ability,
    required this.trained,
    required this.errors,
  });

  final String ability;
  final int trained;
  final int errors;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final maxValue = [trained, errors, 1].reduce((a, b) => a > b ? a : b);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(ability)),
              Text('训练 $trained · 错误 $errors'),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: trained / maxValue,
                  minHeight: 8,
                  backgroundColor: colors.surfaceContainerHighest,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: LinearProgressIndicator(
                  value: errors / maxValue,
                  minHeight: 8,
                  color: colors.error,
                  backgroundColor: colors.surfaceContainerHighest,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FocusSummary extends StatelessWidget {
  const _FocusSummary({required this.trained, required this.errors});

  final Map<String, int> trained;
  final Map<String, int> errors;

  @override
  Widget build(BuildContext context) {
    final topTraining = _top(trained);
    final topErrors = _top(errors);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('最近训练最多：${topTraining ?? '暂无训练数据'}'),
        const SizedBox(height: 8),
        Text('错误最集中：${topErrors ?? '暂无错误数据'}'),
        const SizedBox(height: 8),
        const Text('建议优先选择错误集中的能力点做下一次训练。'),
      ],
    );
  }

  String? _top(Map<String, int> values) {
    if (values.isEmpty) return null;
    final entries = values.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return '${entries.first.key}（${entries.first.value}）';
  }
}
