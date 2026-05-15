import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories.dart';
import '../../domain/training_content.dart';
import '../providers.dart';
import '../widgets/common.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  bool _recommending = false;
  String _aiRecommendation = '';

  @override
  Widget build(BuildContext context) {
    final sessions = ref.watch(sessionsProvider);
    final errors = ref.watch(errorsProvider);

    return PageScaffold(
      title: '今日训练台',
      child: errors.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Text('读取错误库失败：$error'),
        data: (errorList) {
          final template = todayTemplate(errorList);
          final kind = template.kind;
          final mode = trainingModes[1];
          final openErrors = errorList.where((error) => !error.improved).toList()
            ..sort((a, b) => b.date.compareTo(a.date));

          return ListView(
            children: [
              InfoPanel(
                title: '今天要练什么？',
                icon: Icons.flag_outlined,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Chip(label: Text(kind.label)),
                        Chip(label: Text('${mode.minutes} 分钟')),
                        Chip(label: Text(template.abilityPoint)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      template.task,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text('预计输出：${template.output}'),
                    const SizedBox(height: 12),
                    Text('完成标准', style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 6),
                    for (final item in template.completionCriteria)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('• '),
                            Expanded(child: Text(item)),
                          ],
                        ),
                      ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        FilledButton.icon(
                          onPressed: () {
                            context.go('/training?template=${template.id}');
                          },
                          icon: const Icon(Icons.play_arrow_rounded),
                          label: const Text('开始训练'),
                        ),
                        FilledButton.tonalIcon(
                          onPressed: _recommending
                              ? null
                              : _recommendToday,
                          icon: _recommending
                              ? const SizedBox.square(
                                  dimension: 18,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Icon(Icons.auto_awesome_outlined),
                          label: const Text('生成今日训练'),
                        ),
                      ],
                    ),
                    if (_aiRecommendation.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        _aiRecommendation,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              sessions.when(
                loading: () => const LinearProgressIndicator(),
                error: (error, stack) => Text('读取训练失败：$error'),
                data: (items) {
                  final metrics = calculateWeeklyMetrics(items, errorList);
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth > 720 ? 4 : 2;
                      return GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: columns,
                        childAspectRatio: constraints.maxWidth > 720 ? 2.5 : 1.7,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        children: [
                          StatTile(
                            label: '本周训练',
                            value: '${metrics.outputCount}',
                            icon: Icons.check_circle_outline,
                          ),
                          StatTile(
                            label: '有效输出',
                            value: '${metrics.outputCount}',
                            icon: Icons.article_outlined,
                          ),
                          StatTile(
                            label: '错误记录',
                            value: '${metrics.errorCount}',
                            icon: Icons.error_outline,
                          ),
                          StatTile(
                            label: '重复错误',
                            value: '${metrics.repeatedTop3.length}',
                            icon: Icons.repeat_outlined,
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 16),
              InfoPanel(
                title: '待修正问题',
                icon: Icons.build_outlined,
                child: openErrors.isEmpty
                    ? const Text('暂无待修正错误。完成一次训练后，这里会显示下一次要修的具体问题。')
                    : Column(
                        children: [
                          for (final error in openErrors.take(3))
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(error.title),
                              subtitle: Text(
                                '${error.errorType} · ${error.nextReminder}',
                              ),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => context.go('/errors'),
                            ),
                        ],
                      ),
              ),
              const SizedBox(height: 16),
              InfoPanel(
                title: '30 天起步计划',
                icon: Icons.calendar_month_outlined,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final item in thirtyDayPlan)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(item),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _recommendToday() async {
    setState(() => _recommending = true);
    try {
      final repository = ref.read(repositoryProvider);
      final sessions = await repository.getSessions();
      final errors = await repository.getErrors();
      final recommendation = await (await ref.read(aiCoachProvider.future))
          .recommendNextTraining(sessions, errors);
      if (mounted) {
        setState(() => _aiRecommendation = recommendation);
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('生成今日训练失败：$error')),
        );
      }
    } finally {
      if (mounted) setState(() => _recommending = false);
    }
  }
}
