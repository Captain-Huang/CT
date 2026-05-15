import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/app_database.dart';
import '../../domain/training_content.dart';
import '../providers.dart';
import '../widgets/common.dart';
import 'feedback_page.dart';

class ErrorsPage extends ConsumerStatefulWidget {
  const ErrorsPage({super.key});

  @override
  ConsumerState<ErrorsPage> createState() => _ErrorsPageState();
}

class _ErrorsPageState extends ConsumerState<ErrorsPage> {
  String _kindFilter = '全部';
  String _typeFilter = '全部';
  bool _repeatedFirst = true;

  @override
  Widget build(BuildContext context) {
    final errors = ref.watch(errorsProvider);
    return PageScaffold(
      title: '错误库',
      actions: [
        TextButton.icon(
          onPressed: () => showDialog<void>(
            context: context,
            builder: (context) => const ErrorRecordDialog(
              kind: TrainingKind.cognitive,
            ),
          ),
          icon: const Icon(Icons.add),
          label: const Text('新增错误'),
        ),
      ],
      child: errors.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Text('读取错误库失败：$error'),
        data: (items) {
          final filtered = items.where((item) {
            final kindOk = _kindFilter == '全部' ||
                TrainingKind.fromValue(item.trainingType).label == _kindFilter;
            final typeOk = _typeFilter == '全部' || item.errorType == _typeFilter;
            return kindOk && typeOk;
          }).toList();
          if (_repeatedFirst) {
            filtered.sort((a, b) {
              final repeatedCompare = (b.repeated ? 1 : 0).compareTo(
                a.repeated ? 1 : 0,
              );
              if (repeatedCompare != 0) return repeatedCompare;
              return b.date.compareTo(a.date);
            });
          }

          return Column(
            children: [
              InfoPanel(
                title: '筛选',
                icon: Icons.filter_list_outlined,
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SizedBox(
                      width: 220,
                      child: DropdownButtonFormField<String>(
                        initialValue: _kindFilter,
                        decoration: fieldDecoration('训练类型'),
                        items: const [
                          DropdownMenuItem(value: '全部', child: Text('全部')),
                          DropdownMenuItem(value: '认知训练', child: Text('认知训练')),
                          DropdownMenuItem(value: '沟通训练', child: Text('沟通训练')),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              _kindFilter = value;
                              _typeFilter = '全部';
                            });
                          }
                        },
                      ),
                    ),
                    SizedBox(
                      width: 240,
                      child: DropdownButtonFormField<String>(
                        initialValue: _typeFilter,
                        decoration: fieldDecoration('错误类型'),
                        items: [
                          const DropdownMenuItem(value: '全部', child: Text('全部')),
                          for (final type in _availableTypes())
                            DropdownMenuItem(value: type, child: Text(type)),
                        ],
                        onChanged: (value) {
                          if (value != null) setState(() => _typeFilter = value);
                        },
                      ),
                    ),
                    FilterChip(
                      selected: _repeatedFirst,
                      label: const Text('重复错误优先'),
                      onSelected: (value) => setState(() => _repeatedFirst = value),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: filtered.isEmpty
                    ? const EmptyState(
                        title: '没有匹配的错误',
                        message: '训练结束后记录错误，这里会成为后续修正的主入口。',
                        icon: Icons.bug_report_outlined,
                      )
                    : ListView.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          return _ErrorTile(error: filtered[index]);
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  List<String> _availableTypes() {
    if (_kindFilter == '认知训练') return cognitiveErrorTypes;
    if (_kindFilter == '沟通训练') return communicationErrorTypes;
    return [...cognitiveErrorTypes, ...communicationErrorTypes];
  }
}

class _ErrorTile extends ConsumerWidget {
  const _ErrorTile({required this.error});

  final ErrorRecord error;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kind = TrainingKind.fromValue(error.trainingType);
    return InfoPanel(
      title: error.title,
      icon: error.improved ? Icons.verified_outlined : Icons.error_outline,
      trailing: Switch(
        value: error.improved,
        onChanged: (value) {
          ref.read(repositoryProvider).markErrorImproved(error.id, value);
        },
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            children: [
              Chip(label: Text(kind.label)),
              Chip(label: Text(error.errorType)),
              if (error.repeated) const Chip(label: Text('重复出现')),
              if (error.improved) const Chip(label: Text('已改善')),
            ],
          ),
          const SizedBox(height: 8),
          Text(error.description),
          const SizedBox(height: 8),
          Text('触发场景：${error.triggerScene}'),
          Text('当时想法：${error.thoughtAtTheTime}'),
          Text('更好做法：${error.betterPractice}'),
          Text('下次提醒：${error.nextReminder}'),
        ],
      ),
    );
  }
}
