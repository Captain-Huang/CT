import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/app_database.dart';
import '../../data/repositories.dart';
import '../../domain/ai_feedback_service.dart';
import '../../domain/training_content.dart';
import '../providers.dart';
import '../widgets/common.dart';
import 'feedback_page.dart';

class AiChatPage extends ConsumerStatefulWidget {
  const AiChatPage({super.key});

  @override
  ConsumerState<AiChatPage> createState() => _AiChatPageState();
}

class _AiChatPageState extends ConsumerState<AiChatPage> {
  final _input = TextEditingController();
  final _scrollController = ScrollController();
  int? _selectedConversationId;
  bool _sending = false;
  bool _includeTrainings = false;
  bool _includeErrors = false;
  bool _includeReviews = false;

  static const _quickPrompts = [
    '拆解问题',
    '改写表达',
    '准备沟通',
    '复盘错误',
    '生成训练任务',
    '总结最近模式',
  ];

  @override
  void dispose() {
    _input.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final conversationsAsync = ref.watch(chatConversationsProvider);
    final width = MediaQuery.sizeOf(context).width;
    final desktop = width >= 980;

    return conversationsAsync.when(
      loading: () => const PageScaffold(
        title: 'AI 对话',
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => PageScaffold(
        title: 'AI 对话',
        child: Text('读取会话失败：$error'),
      ),
      data: (conversations) {
        _selectFirstConversation(conversations);
        final selected = _selectedConversation(conversations);
        final messagesAsync = selected == null
            ? const AsyncValue<List<ChatMessage>>.data([])
            : ref.watch(chatMessagesProvider(selected.id));

        return PageScaffold(
          title: 'AI 对话',
          actions: [
            if (!desktop)
              IconButton(
                tooltip: '上下文',
                onPressed: () => _showContextSheet(selected),
                icon: const Icon(Icons.tune_outlined),
              ),
            IconButton(
              tooltip: '新建对话',
              onPressed: _createConversation,
              icon: const Icon(Icons.add_comment_outlined),
            ),
          ],
          child: desktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: 248,
                      child: _ConversationList(
                        conversations: conversations,
                        selectedId: _selectedConversationId,
                        onSelect: (conversation) => _selectConversation(conversation),
                        onCreate: _createConversation,
                        onRename: _renameConversation,
                        onDelete: _deleteConversation,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ChatSurface(
                        selected: selected,
                        messagesAsync: messagesAsync,
                        sending: _sending,
                        input: _input,
                        scrollController: _scrollController,
                        quickPrompts: _quickPrompts,
                        onQuickPrompt: _useQuickPrompt,
                        onSend: _sendMessage,
                        onAssistantAction: _handleAssistantAction,
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 280,
                      child: _ContextPanel(
                        includeTrainings: _includeTrainings,
                        includeErrors: _includeErrors,
                        includeReviews: _includeReviews,
                        onChanged: _updateContextSelection,
                      ),
                    ),
                  ],
                )
              : Column(
                  children: [
                    _MobileConversationPicker(
                      conversations: conversations,
                      selected: selected,
                      onSelect: (conversation) => _selectConversation(conversation),
                      onCreate: _createConversation,
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: _ChatSurface(
                        selected: selected,
                        messagesAsync: messagesAsync,
                        sending: _sending,
                        input: _input,
                        scrollController: _scrollController,
                        quickPrompts: _quickPrompts,
                        onQuickPrompt: _useQuickPrompt,
                        onSend: _sendMessage,
                        onAssistantAction: _handleAssistantAction,
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }

  void _selectFirstConversation(List<ChatConversation> conversations) {
    if (_selectedConversationId != null || conversations.isEmpty) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _selectedConversationId != null) return;
      _selectConversation(conversations.first);
    });
  }

  ChatConversation? _selectedConversation(List<ChatConversation> conversations) {
    if (conversations.isEmpty) return null;
    return conversations
        .where((item) => item.id == _selectedConversationId)
        .firstOrNull ?? conversations.first;
  }

  void _selectConversation(ChatConversation conversation) {
    final contextFlags = _decodeContext(conversation.pinnedContextJson);
    setState(() {
      _selectedConversationId = conversation.id;
      _includeTrainings = contextFlags['trainings'] ?? false;
      _includeErrors = contextFlags['errors'] ?? false;
      _includeReviews = contextFlags['reviews'] ?? false;
    });
  }

  Future<void> _createConversation() async {
    final id = await ref.read(repositoryProvider).createChatConversation();
    if (!mounted) return;
    setState(() => _selectedConversationId = id);
  }

  Future<void> _renameConversation(ChatConversation conversation) async {
    final controller = TextEditingController(text: conversation.title);
    final title = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('重命名对话'),
        content: TextField(
          controller: controller,
          decoration: fieldDecoration('标题'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(controller.text),
            child: const Text('保存'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (title == null) return;
    await ref.read(repositoryProvider).renameChatConversation(conversation.id, title);
  }

  Future<void> _deleteConversation(ChatConversation conversation) async {
    await ref.read(repositoryProvider).deleteChatConversation(conversation.id);
    if (mounted && _selectedConversationId == conversation.id) {
      setState(() => _selectedConversationId = null);
    }
  }

  void _useQuickPrompt(String prompt) {
    final current = _input.text.trim();
    _input.text = current.isEmpty ? prompt : '$current\n$prompt';
    _input.selection = TextSelection.collapsed(offset: _input.text.length);
  }

  Future<void> _sendMessage() async {
    final text = _input.text.trim();
    if (text.isEmpty || _sending) return;
    setState(() => _sending = true);

    try {
      final repository = ref.read(repositoryProvider);
      final conversationId =
          _selectedConversationId ?? await repository.createChatConversation();
      if (_selectedConversationId == null) {
        setState(() => _selectedConversationId = conversationId);
      }
      await repository.updateChatContext(conversationId, _currentContextFlags());
      await repository.addChatMessage(
        conversationId: conversationId,
        role: 'user',
        content: text,
      );
      _input.clear();

      final messages = await repository.getChatMessages(conversationId);
      final response = await (await ref.read(aiCoachProvider.future)).sendChatMessage(
        messages: messages,
        context: await _buildAiContext(),
      );
      await repository.addChatMessage(
        conversationId: conversationId,
        role: 'assistant',
        content: response,
      );
      if (messages.length <= 1) {
        await repository.renameChatConversation(
          conversationId,
          _titleFrom(text),
        );
      }
      _scrollToBottom();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$error'),
            action: SnackBarAction(
              label: '去设置',
              onPressed: () => context.go('/settings'),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<Map<String, dynamic>> _buildAiContext() async {
    final repository = ref.read(repositoryProvider);
    final context = <String, dynamic>{};
    if (_includeTrainings) {
      final sessions = await repository.getSessions();
      context['recentTrainings'] = sessions.take(6).map((session) {
        return {
          'type': TrainingKind.fromValue(session.trainingType).label,
          'template': templateById(session.templateId).title,
          'status': session.status,
          'date': session.createdAt.toIso8601String(),
        };
      }).toList();
    }
    if (_includeErrors) {
      final errors = await repository.getErrors();
      context['recentErrors'] = errors.take(8).map((error) {
        return {
          'title': error.title,
          'type': error.errorType,
          'repeated': error.repeated,
          'improved': error.improved,
          'nextReminder': error.nextReminder,
        };
      }).toList();
    }
    if (_includeReviews) {
      final daily = ref.read(dailyReviewsProvider).maybeWhen(
            data: (items) => items,
            orElse: () => <DailyReview>[],
          );
      final weekly = ref.read(weeklyReviewsProvider).maybeWhen(
            data: (items) => items,
            orElse: () => <WeeklyReview>[],
          );
      context['recentReviews'] = {
        'daily': daily.take(3).map((item) => item.tomorrowFix).toList(),
        'weekly': weekly.take(2).map((item) => item.focusNextWeek).toList(),
      };
    }
    return context;
  }

  void _updateContextSelection({
    bool? trainings,
    bool? errors,
    bool? reviews,
  }) {
    setState(() {
      _includeTrainings = trainings ?? _includeTrainings;
      _includeErrors = errors ?? _includeErrors;
      _includeReviews = reviews ?? _includeReviews;
    });
    final selectedId = _selectedConversationId;
    if (selectedId != null) {
      ref.read(repositoryProvider).updateChatContext(
            selectedId,
            _currentContextFlags(),
          );
    }
  }

  Map<String, bool> _currentContextFlags() => {
        'trainings': _includeTrainings,
        'errors': _includeErrors,
        'reviews': _includeReviews,
      };

  Map<String, bool> _decodeContext(String jsonText) {
    try {
      final data = jsonDecode(jsonText) as Map<String, dynamic>;
      return {
        'trainings': data['trainings'] as bool? ?? false,
        'errors': data['errors'] as bool? ?? false,
        'reviews': data['reviews'] as bool? ?? false,
      };
    } catch (_) {
      return {'trainings': false, 'errors': false, 'reviews': false};
    }
  }

  void _showContextSheet(ChatConversation? selected) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16),
        child: _ContextPanel(
          includeTrainings: _includeTrainings,
          includeErrors: _includeErrors,
          includeReviews: _includeReviews,
          onChanged: _updateContextSelection,
        ),
      ),
    );
  }

  Future<void> _handleAssistantAction(String action, ChatMessage message) async {
    switch (action) {
      case 'training':
        final templateId = message.content.contains('表达')
            ? 'communication_rewrite'
            : 'cognitive_problem_breakdown';
        context.go('/training?template=$templateId');
      case 'error':
        showDialog<void>(
          context: context,
          builder: (context) => ErrorRecordDialog(
            kind: TrainingKind.cognitive,
            draft: AiErrorDraft(
              title: 'AI 对话暴露的问题',
              description: message.content,
              errorType: '复盘太空泛',
              triggerScene: 'AI 对话',
              thoughtAtTheTime: '我在对话中暴露了一个需要修正的模式。',
              betterPractice: '把这条反馈转成一次具体训练，并记录下次提醒。',
              nextReminder: '下次遇到类似问题，先写出事实、判断和下一步。',
              repeated: false,
            ),
          ),
        );
      case 'review':
        await ref.read(repositoryProvider).saveDailyReview(
              completedTraining: 'AI 对话',
              outputs: message.content,
              exposedErrors: '',
              tomorrowFix: '从这次 AI 对话继续整理成一次复盘。',
            );
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('已保存到每日复盘')),
        );
        context.go('/review');
      case 'copy':
        Clipboard.setData(ClipboardData(text: message.content));
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('已复制')),
        );
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
      );
    });
  }

  String _titleFrom(String text) {
    final oneLine = text.replaceAll('\n', ' ').trim();
    if (oneLine.length <= 18) return oneLine;
    return oneLine.substring(0, 18);
  }
}

class _ConversationList extends StatelessWidget {
  const _ConversationList({
    required this.conversations,
    required this.selectedId,
    required this.onSelect,
    required this.onCreate,
    required this.onRename,
    required this.onDelete,
  });

  final List<ChatConversation> conversations;
  final int? selectedId;
  final ValueChanged<ChatConversation> onSelect;
  final VoidCallback onCreate;
  final ValueChanged<ChatConversation> onRename;
  final ValueChanged<ChatConversation> onDelete;

  @override
  Widget build(BuildContext context) {
    return InfoPanel(
      title: '会话',
      icon: Icons.forum_outlined,
      trailing: IconButton(
        tooltip: '新建对话',
        onPressed: onCreate,
        icon: const Icon(Icons.add),
      ),
      child: conversations.isEmpty
          ? const Text('还没有会话。发送第一条消息后会自动创建。')
          : ListView.builder(
              shrinkWrap: true,
              itemCount: conversations.length,
              itemBuilder: (context, index) {
                final item = conversations[index];
                final selected = item.id == selectedId;
                return ListTile(
                  selected: selected,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                  title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: Text(formatShortDate(item.updatedAt)),
                  onTap: () => onSelect(item),
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'rename') onRename(item);
                      if (value == 'delete') onDelete(item);
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'rename', child: Text('重命名')),
                      PopupMenuItem(value: 'delete', child: Text('删除')),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class _MobileConversationPicker extends StatelessWidget {
  const _MobileConversationPicker({
    required this.conversations,
    required this.selected,
    required this.onSelect,
    required this.onCreate,
  });

  final List<ChatConversation> conversations;
  final ChatConversation? selected;
  final ValueChanged<ChatConversation> onSelect;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: DropdownButtonFormField<int>(
            initialValue: selected?.id,
            decoration: fieldDecoration('当前会话'),
            items: [
              for (final item in conversations)
                DropdownMenuItem(value: item.id, child: Text(item.title)),
            ],
            onChanged: (id) {
              final item = conversations.where((item) => item.id == id).firstOrNull;
              if (item != null) onSelect(item);
            },
          ),
        ),
        const SizedBox(width: 8),
        IconButton.filledTonal(
          onPressed: onCreate,
          icon: const Icon(Icons.add_comment_outlined),
        ),
      ],
    );
  }
}

class _ChatSurface extends StatelessWidget {
  const _ChatSurface({
    required this.selected,
    required this.messagesAsync,
    required this.sending,
    required this.input,
    required this.scrollController,
    required this.quickPrompts,
    required this.onQuickPrompt,
    required this.onSend,
    required this.onAssistantAction,
  });

  final ChatConversation? selected;
  final AsyncValue<List<ChatMessage>> messagesAsync;
  final bool sending;
  final TextEditingController input;
  final ScrollController scrollController;
  final List<String> quickPrompts;
  final ValueChanged<String> onQuickPrompt;
  final VoidCallback onSend;
  final void Function(String action, ChatMessage message) onAssistantAction;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.chat_bubble_outline, size: 20, color: colors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    selected?.title ?? 'AI 对话',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: messagesAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Text('读取消息失败：$error'),
                data: (messages) {
                  if (messages.isEmpty) {
                    return const EmptyState(
                      title: '你想让我帮你做什么？',
                      message: '拆问题、改表达、准备沟通，或者复盘一次错误。',
                      icon: Icons.psychology_alt_outlined,
                    );
                  }
                  return ListView.builder(
                    controller: scrollController,
                    itemCount: messages.length + (sending ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index >= messages.length) {
                        return const _ThinkingBubble();
                      }
                      final message = messages[index];
                      return _MessageBubble(
                        message: message,
                        onAction: (action) => onAssistantAction(action, message),
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final prompt in quickPrompts)
                    ActionChip(
                      label: Text(prompt),
                      onPressed: () => onQuickPrompt(prompt),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    controller: input,
                    minLines: 1,
                    maxLines: 5,
                    decoration: fieldDecoration('输入你的问题或训练材料'),
                    textInputAction: TextInputAction.newline,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  tooltip: sending ? '发送中' : '发送',
                  onPressed: sending ? null : onSend,
                  icon: sending
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send_outlined),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.message,
    required this.onAction,
  });

  final ChatMessage message;
  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    final isUser = message.role == 'user';
    final colors = Theme.of(context).colorScheme;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isUser ? colors.primaryContainer : colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment:
                isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              SelectableText(message.content),
              if (!isUser) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    TextButton(onPressed: () => onAction('training'), child: const Text('转训练')),
                    TextButton(onPressed: () => onAction('error'), child: const Text('记错误')),
                    TextButton(onPressed: () => onAction('review'), child: const Text('进复盘')),
                    TextButton(onPressed: () => onAction('copy'), child: const Text('复制')),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ThinkingBubble extends StatelessWidget {
  const _ThinkingBubble();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Text('教练正在思考...'),
      ),
    );
  }
}

class _ContextPanel extends ConsumerWidget {
  const _ContextPanel({
    required this.includeTrainings,
    required this.includeErrors,
    required this.includeReviews,
    required this.onChanged,
  });

  final bool includeTrainings;
  final bool includeErrors;
  final bool includeReviews;
  final void Function({bool? trainings, bool? errors, bool? reviews}) onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessions = ref.watch(sessionsProvider).maybeWhen(
          data: (items) => items,
          orElse: () => <TrainingSession>[],
        );
    final errors = ref.watch(errorsProvider).maybeWhen(
          data: (items) => items,
          orElse: () => <ErrorRecord>[],
        );
    final metrics = calculateWeeklyMetrics(sessions, errors);
    final openErrors = errors.where((item) => !item.improved).take(3).toList();
    return InfoPanel(
      title: '上下文',
      icon: Icons.tune_outlined,
      child: ListView(
        shrinkWrap: true,
        children: [
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: includeTrainings,
            title: const Text('带入最近训练'),
            onChanged: (value) => onChanged(trainings: value ?? false),
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: includeErrors,
            title: const Text('带入最近错误'),
            onChanged: (value) => onChanged(errors: value ?? false),
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: includeReviews,
            title: const Text('带入复盘摘要'),
            onChanged: (value) => onChanged(reviews: value ?? false),
          ),
          const Divider(),
          Text('本周训练：${metrics.outputCount} 次'),
          Text('本周错误：${metrics.errorCount} 个'),
          const SizedBox(height: 12),
          Text('待修正错误', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 6),
          if (openErrors.isEmpty)
            const Text('暂无待修正错误。')
          else
            for (final error in openErrors)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('• ${error.errorType}：${error.nextReminder}'),
              ),
        ],
      ),
    );
  }
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
