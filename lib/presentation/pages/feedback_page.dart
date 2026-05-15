import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/app_database.dart';
import '../../domain/ai_feedback_service.dart';
import '../../domain/training_content.dart';
import '../providers.dart';
import '../widgets/common.dart';

class FeedbackPage extends ConsumerStatefulWidget {
  const FeedbackPage({super.key, this.sessionId});

  final int? sessionId;

  @override
  ConsumerState<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends ConsumerState<FeedbackPage> {
  final _selfReview = {
    for (final question in selfReviewQuestions) question: false,
  };

  @override
  Widget build(BuildContext context) {
    final sessions = ref.watch(sessionsProvider);
    final errors = ref.watch(errorsProvider);
    return PageScaffold(
      title: '反馈',
      child: sessions.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Text('读取反馈失败：$error'),
        data: (items) {
          final submitted = items.where((item) => item.status != 'draft').toList();
          final session = widget.sessionId == null
              ? (submitted.isEmpty ? null : submitted.first)
              : items.where((item) => item.id == widget.sessionId).firstOrNull;
          if (session == null) {
            return const EmptyState(
              title: '还没有可反馈的训练',
              message: '先完成一次训练，提交后会在这里看到自评、AI 点评和错误记录入口。',
              icon: Icons.rate_review_outlined,
            );
          }
          final template = templateById(session.templateId);
          final feedback = AiCoachResult.fromJson(session.aiFeedbackJson);
          final kind = TrainingKind.fromValue(session.trainingType);
          final errorItems = errors.maybeWhen<List<ErrorRecord>>(
            data: (items) => items,
            orElse: () => <ErrorRecord>[],
          );
          final sessionErrors = errorItems
              .where((error) => error.sessionId == session.id)
              .toList();

          return ListView(
            children: [
              InfoPanel(
                title: '${template.title} · ${modeById(session.mode).minutes} 分钟',
                icon: Icons.assignment_turned_in_outlined,
                child: Text(
                  session.status == 'completed'
                      ? '本次训练闭环已完成。'
                      : '请完成自评，并至少记录一个错误，训练才算闭环完成。',
                ),
              ),
              const SizedBox(height: 16),
              InfoPanel(
                title: 'AI 点评',
                icon: Icons.psychology_alt_outlined,
                child: Column(
                  children: [
                    _FeedbackLine(title: '你做得有效的地方', text: feedback.effective),
                    _FeedbackLine(title: '最大的问题', text: feedback.mainProblem),
                    _FeedbackLine(title: '一个具体修改建议', text: feedback.suggestion),
                    _FeedbackLine(title: '下次训练建议', text: feedback.nextTraining),
                    if (feedback.warning.isNotEmpty)
                      _FeedbackLine(title: '兜底提示', text: feedback.warning),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              InfoPanel(
                title: '自评反馈',
                icon: Icons.checklist_outlined,
                child: Column(
                  children: [
                    for (final question in selfReviewQuestions)
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _selfReview[question] ?? false,
                        title: Text(question),
                        onChanged: (value) {
                          setState(() => _selfReview[question] = value ?? false);
                          ref
                              .read(repositoryProvider)
                              .saveSelfReview(session.id, _selfReview);
                        },
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              InfoPanel(
                title: '错误记录',
                icon: Icons.bug_report_outlined,
                trailing: FilledButton.icon(
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (context) => ErrorRecordDialog(
                      sessionId: session.id,
                      kind: kind,
                    ),
                  ),
                  icon: const Icon(Icons.add),
                  label: const Text('记录错误'),
                ),
                child: sessionErrors.isEmpty
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('还没有为本次训练记录错误。请至少记录一个，写清楚下次怎么修。'),
                          if (feedback.errorDrafts.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Text(
                              'AI 错误草稿',
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                            const SizedBox(height: 6),
                            for (final draft in feedback.errorDrafts)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(draft.title),
                                subtitle: Text('${draft.errorType} · ${draft.nextReminder}'),
                                trailing: FilledButton.tonal(
                                  onPressed: () => showDialog<void>(
                                    context: context,
                                    builder: (context) => ErrorRecordDialog(
                                      sessionId: session.id,
                                      kind: kind,
                                      draft: draft,
                                    ),
                                  ),
                                  child: const Text('确认记录'),
                                ),
                              ),
                          ],
                        ],
                      )
                    : Column(
                        children: [
                          for (final error in sessionErrors)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(error.title),
                              subtitle: Text('${error.errorType} · ${error.nextReminder}'),
                              trailing: error.improved
                                  ? const Icon(Icons.verified_outlined)
                                  : null,
                            ),
                        ],
                      ),
              ),
              const SizedBox(height: 16),
              InfoPanel(
                title: '下一步修正',
                icon: Icons.trending_up_outlined,
                child: Text(session.nextSuggestion),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FeedbackLine extends StatelessWidget {
  const _FeedbackLine({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 132,
            child: Text(
              title,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
          Expanded(child: Text(text.isEmpty ? '暂无反馈' : text)),
        ],
      ),
    );
  }
}

class ErrorRecordDialog extends ConsumerStatefulWidget {
  const ErrorRecordDialog({
    super.key,
    this.sessionId,
    required this.kind,
    this.draft,
  });

  final int? sessionId;
  final TrainingKind kind;
  final AiErrorDraft? draft;

  @override
  ConsumerState<ErrorRecordDialog> createState() => _ErrorRecordDialogState();
}

class _ErrorRecordDialogState extends ConsumerState<ErrorRecordDialog> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _scene = TextEditingController();
  final _thought = TextEditingController();
  final _better = TextEditingController();
  final _reminder = TextEditingController();
  late String _errorType = errorTypesForKind(widget.kind).first;
  bool _repeated = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final draft = widget.draft?.normalized(widget.kind);
    if (draft != null) {
      _title.text = draft.title;
      _description.text = draft.description;
      _scene.text = draft.triggerScene;
      _thought.text = draft.thoughtAtTheTime;
      _better.text = draft.betterPractice;
      _reminder.text = draft.nextReminder;
      _errorType = draft.errorType;
      _repeated = draft.repeated;
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _scene.dispose();
    _thought.dispose();
    _better.dispose();
    _reminder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('记录一个错误'),
      content: SizedBox(
        width: 620,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _title,
                  decoration: fieldDecoration('错误标题'),
                  validator: _required,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: _errorType,
                  decoration: fieldDecoration('错误类型'),
                  items: [
                    for (final type in errorTypesForKind(widget.kind))
                      DropdownMenuItem(value: type, child: Text(type)),
                  ],
                  onChanged: (value) {
                    if (value != null) setState(() => _errorType = value);
                  },
                ),
                const SizedBox(height: 12),
                _textField(_description, '错误描述'),
                _textField(_scene, '触发场景'),
                _textField(_thought, '当时我是怎么想的'),
                _textField(_better, '更好的做法'),
                _textField(_reminder, '下次提醒'),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _repeated,
                  title: const Text('是否重复出现'),
                  onChanged: (value) => setState(() => _repeated = value),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: const Text('保存错误'),
        ),
      ],
    );
  }

  Widget _textField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        decoration: fieldDecoration(label),
        minLines: 2,
        maxLines: 5,
        validator: _required,
      ),
    );
  }

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '请填写';
    }
    return null;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    await ref.read(repositoryProvider).addError(
          sessionId: widget.sessionId,
          kind: widget.kind,
          title: _title.text.trim(),
          description: _description.text.trim(),
          errorType: _errorType,
          triggerScene: _scene.text.trim(),
          thoughtAtTheTime: _thought.text.trim(),
          betterPractice: _better.text.trim(),
          nextReminder: _reminder.text.trim(),
          repeated: _repeated,
        );
    if (mounted) Navigator.of(context).pop();
  }
}
