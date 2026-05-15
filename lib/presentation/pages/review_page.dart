import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/app_database.dart';
import '../../data/repositories.dart';
import '../providers.dart';
import '../widgets/common.dart';

class ReviewPage extends ConsumerStatefulWidget {
  const ReviewPage({super.key});

  @override
  ConsumerState<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends ConsumerState<ReviewPage> {
  final _dailyTraining = TextEditingController();
  final _dailyOutputs = TextEditingController();
  final _dailyErrors = TextEditingController();
  final _dailyFix = TextEditingController();
  final _valuable = TextEditingController();
  final _keep = TextEditingController();
  final _reduce = TextEditingController();
  final _focus = TextEditingController();

  @override
  void dispose() {
    _dailyTraining.dispose();
    _dailyOutputs.dispose();
    _dailyErrors.dispose();
    _dailyFix.dispose();
    _valuable.dispose();
    _keep.dispose();
    _reduce.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sessions = ref.watch(sessionsProvider).maybeWhen<List<TrainingSession>>(
          data: (items) => items,
          orElse: () => <TrainingSession>[],
        );
    final errors = ref.watch(errorsProvider).maybeWhen<List<ErrorRecord>>(
          data: (items) => items,
          orElse: () => <ErrorRecord>[],
        );
    final dailyReviews = ref.watch(dailyReviewsProvider).maybeWhen<List<DailyReview>>(
          data: (items) => items,
          orElse: () => <DailyReview>[],
        );
    final weeklyReviews =
        ref.watch(weeklyReviewsProvider).maybeWhen<List<WeeklyReview>>(
          data: (items) => items,
          orElse: () => <WeeklyReview>[],
        );
    final metrics = calculateWeeklyMetrics(sessions, errors);

    return PageScaffold(
      title: '复盘',
      child: ListView(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 720 ? 4 : 2;
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: columns,
                childAspectRatio: constraints.maxWidth > 720 ? 2.4 : 1.7,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  StatTile(
                    label: '训练天数',
                    value: '${metrics.trainingDays}',
                    icon: Icons.calendar_today_outlined,
                  ),
                  StatTile(
                    label: '认知训练',
                    value: '${metrics.cognitiveCount}',
                    icon: Icons.psychology_outlined,
                  ),
                  StatTile(
                    label: '沟通训练',
                    value: '${metrics.communicationCount}',
                    icon: Icons.forum_outlined,
                  ),
                  StatTile(
                    label: '错误数量',
                    value: '${metrics.errorCount}',
                    icon: Icons.error_outline,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          InfoPanel(
            title: '每日复盘 · 3 分钟',
            icon: Icons.today_outlined,
            child: Column(
              children: [
                _field(_dailyTraining, '今天完成了什么训练？'),
                _field(_dailyOutputs, '今天产生了什么输出？'),
                _field(_dailyErrors, '今天暴露了什么错误？'),
                _field(_dailyFix, '明天要修正什么？'),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.icon(
                    onPressed: _saveDaily,
                    icon: const Icon(Icons.save_outlined),
                    label: const Text('保存每日复盘'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          InfoPanel(
            title: '每周复盘 · 30 分钟',
            icon: Icons.date_range_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('重复错误 Top 3：${metrics.repeatedTop3.isEmpty ? '暂无' : metrics.repeatedTop3.join('、')}'),
                const SizedBox(height: 12),
                _field(_valuable, '最有价值的一次训练'),
                _field(_keep, '下周保留什么'),
                _field(_reduce, '下周减少什么'),
                _field(_focus, '下周重点修正什么'),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.icon(
                    onPressed: () => _saveWeekly(metrics),
                    icon: const Icon(Icons.save_outlined),
                    label: const Text('保存每周复盘'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          InfoPanel(
            title: '历史复盘',
            icon: Icons.history_outlined,
            child: Column(
              children: [
                if (dailyReviews.isEmpty && weeklyReviews.isEmpty)
                  const Text('暂无复盘记录。'),
                for (final review in dailyReviews.take(3))
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('每日复盘 ${formatShortDate(review.date)}'),
                    subtitle: Text(review.tomorrowFix),
                  ),
                for (final review in weeklyReviews.take(3))
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('每周复盘 ${formatShortDate(review.weekStart)}'),
                    subtitle: Text(
                      '重复错误：${(jsonDecode(review.repeatedTop3Json) as List).join('、')}',
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: fieldDecoration(label),
        minLines: 2,
        maxLines: 4,
      ),
    );
  }

  Future<void> _saveDaily() async {
    await ref.read(repositoryProvider).saveDailyReview(
          completedTraining: _dailyTraining.text.trim(),
          outputs: _dailyOutputs.text.trim(),
          exposedErrors: _dailyErrors.text.trim(),
          tomorrowFix: _dailyFix.text.trim(),
        );
    _dailyTraining.clear();
    _dailyOutputs.clear();
    _dailyErrors.clear();
    _dailyFix.clear();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('每日复盘已保存')),
      );
    }
  }

  Future<void> _saveWeekly(WeeklyMetrics metrics) async {
    await ref.read(repositoryProvider).saveWeeklyReview(
          metrics: metrics,
          mostValuableTraining: _valuable.text.trim(),
          keepNextWeek: _keep.text.trim(),
          reduceNextWeek: _reduce.text.trim(),
          focusNextWeek: _focus.text.trim(),
        );
    _valuable.clear();
    _keep.clear();
    _reduce.clear();
    _focus.clear();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('每周复盘已保存')),
      );
    }
  }
}
