import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/training_content.dart';
import '../providers.dart';
import '../widgets/common.dart';

class TrainingPage extends ConsumerStatefulWidget {
  const TrainingPage({super.key, this.initialTemplateId});

  final String? initialTemplateId;

  @override
  ConsumerState<TrainingPage> createState() => _TrainingPageState();
}

class _TrainingPageState extends ConsumerState<TrainingPage> {
  late TrainingKind _kind;
  late TrainingMode _mode;
  late TrainingTemplate _template;
  final _controllers = <String, TextEditingController>{};
  Timer? _timer;
  int _remainingSeconds = trainingModes[1].minutes * 60;
  int? _draftId;
  bool _submitting = false;
  bool _askingCoach = false;
  List<String> _followUps = const [];

  @override
  void initState() {
    super.initState();
    _template = widget.initialTemplateId == null
        ? trainingTemplates.first
        : templateById(widget.initialTemplateId!);
    _kind = _template.kind;
    _mode = trainingModes[1];
    _remainingSeconds = _mode.minutes * 60;
    _syncControllers();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final visibleFields = fieldsForMode(_template, _mode);
    return PageScaffold(
      title: '训练',
      actions: [
        TextButton.icon(
          onPressed: _saveDraft,
          icon: const Icon(Icons.save_outlined),
          label: const Text('保存草稿'),
        ),
      ],
      child: ListView(
        children: [
          InfoPanel(
            title: '训练设置',
            icon: Icons.tune_outlined,
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                SizedBox(
                  width: 240,
                  child: DropdownButtonFormField<TrainingKind>(
                    initialValue: _kind,
                    decoration: fieldDecoration('训练类型'),
                    items: [
                      for (final kind in TrainingKind.values)
                        DropdownMenuItem(value: kind, child: Text(kind.label)),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() {
                        _kind = value;
                        _template = trainingTemplates.firstWhere(
                          (template) => template.kind == value,
                        );
                        _syncControllers();
                      });
                    },
                  ),
                ),
                SizedBox(
                  width: 260,
                  child: DropdownButtonFormField<String>(
                    initialValue: _template.id,
                    decoration: fieldDecoration('训练模板'),
                    items: [
                      for (final template in trainingTemplates
                          .where((template) => template.kind == _kind))
                        DropdownMenuItem(
                          value: template.id,
                          child: Text(template.title),
                        ),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() {
                        _template = templateById(value);
                        _syncControllers();
                      });
                    },
                  ),
                ),
                SizedBox(
                  width: 240,
                  child: DropdownButtonFormField<String>(
                    initialValue: _mode.id,
                    decoration: fieldDecoration('训练模式'),
                    items: [
                      for (final mode in trainingModes)
                        DropdownMenuItem(
                          value: mode.id,
                          child: Text('${mode.label} · ${mode.minutes} 分钟'),
                        ),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() {
                        _mode = modeById(value);
                        _remainingSeconds = _mode.minutes * 60;
                        _syncControllers();
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          InfoPanel(
            title: _template.title,
            icon: Icons.assignment_outlined,
            trailing: Wrap(
              spacing: 8,
              children: [
                FilledButton.tonalIcon(
                  onPressed: _askCoach,
                  icon: _askingCoach
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.psychology_alt_outlined),
                  label: const Text('让教练追问'),
                ),
                FilledButton.tonalIcon(
                  onPressed: _toggleTimer,
                  icon: Icon(_timer == null ? Icons.play_arrow : Icons.pause),
                  label: Text(_formatRemaining()),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_template.task),
                const SizedBox(height: 8),
                Text('输出：${_template.output}'),
                const SizedBox(height: 8),
                Text(
                  _mode.description,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                if (_followUps.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text('教练追问', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 6),
                  for (final question in _followUps)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('• '),
                          Expanded(child: Text(question)),
                        ],
                      ),
                    ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final field in visibleFields) ...[
            TextField(
              controller: _controllers[field],
              minLines: 3,
              maxLines: 8,
              decoration: fieldDecoration(field),
              textInputAction: TextInputAction.newline,
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: _submitting ? null : _submit,
            icon: _submitting
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.send_outlined),
            label: const Text('提交训练并生成反馈'),
          ),
        ],
      ),
    );
  }

  void _syncControllers() {
    final fields = fieldsForMode(_template, _mode).toSet();
    final removed = _controllers.keys.where((key) => !fields.contains(key)).toList();
    for (final key in removed) {
      _controllers.remove(key)?.dispose();
    }
    for (final field in fields) {
      _controllers.putIfAbsent(field, TextEditingController.new);
    }
  }

  Map<String, String> _answers() {
    return {
      for (final entry in _controllers.entries) entry.key: entry.value.text.trim(),
    };
  }

  Future<void> _saveDraft() async {
    final repository = ref.read(repositoryProvider);
    final id = await repository.saveDraft(
      id: _draftId,
      kind: _kind,
      mode: _mode,
      template: _template,
      answers: _answers(),
    );
    setState(() => _draftId = id);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('草稿已保存')),
      );
    }
  }

  Future<void> _submit() async {
    final answers = _answers();
    final meaningful = answers.values.where((text) => text.isNotEmpty).length;
    if (meaningful < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('至少完成 2 个回答，训练才算有输出。')),
      );
      return;
    }
    setState(() => _submitting = true);
    final repository = ref.read(repositoryProvider);
    final id = await repository.saveDraft(
      id: _draftId,
      kind: _kind,
      mode: _mode,
      template: _template,
      answers: answers,
    );
    final session = await repository.getSession(id);
    final recentErrors = (await repository.getErrors()).take(10).toList();
    if (session == null) {
      setState(() => _submitting = false);
      return;
    }
    final feedback = await (await ref.read(aiCoachProvider.future))
        .generateFeedback(session, recentErrors);
    await repository.submitTraining(
      id: id,
      answers: answers,
      feedback: feedback,
    );
    if (mounted) {
      context.go('/feedback/$id');
    }
  }

  Future<void> _askCoach() async {
    setState(() => _askingCoach = true);
    try {
      final questions = await (await ref.read(aiCoachProvider.future))
          .generateFollowUps(_template, _answers());
      if (mounted) {
        setState(() => _followUps = questions);
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('教练追问失败：$error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _askingCoach = false);
      }
    }
  }

  void _toggleTimer() {
    if (_timer != null) {
      _timer?.cancel();
      setState(() => _timer = null);
      return;
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 0) {
        timer.cancel();
        setState(() => _timer = null);
        return;
      }
      setState(() => _remainingSeconds--);
    });
    setState(() {});
  }

  String _formatRemaining() {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
