import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/ai_feedback_service.dart';
import '../../domain/training_content.dart';
import '../providers.dart';
import '../widgets/common.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  final _baseUrl = TextEditingController();
  final _model = TextEditingController();
  final _timeout = TextEditingController();
  final _apiKey = TextEditingController();
  bool _enabled = false;
  bool _sendRecentErrors = true;
  bool _hasApiKey = false;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadAiSettings();
  }

  @override
  void dispose() {
    _baseUrl.dispose();
    _model.dispose();
    _timeout.dispose();
    _apiKey.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: '设置',
      child: ListView(
        children: [
          InfoPanel(
            title: 'AI 教练',
            icon: Icons.psychology_alt_outlined,
            child: _loaded
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _enabled,
                        title: const Text('启用真实 AI'),
                        subtitle: const Text('未启用或未填写 Key 时，会自动使用本地模拟教练。'),
                        onChanged: (value) => setState(() => _enabled = value),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          SizedBox(
                            width: 320,
                            child: TextField(
                              controller: _baseUrl,
                              decoration: fieldDecoration('Base URL'),
                            ),
                          ),
                          SizedBox(
                            width: 220,
                            child: TextField(
                              controller: _model,
                              decoration: fieldDecoration('Model'),
                            ),
                          ),
                          SizedBox(
                            width: 160,
                            child: TextField(
                              controller: _timeout,
                              decoration: fieldDecoration('超时秒数'),
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _apiKey,
                        obscureText: true,
                        decoration: fieldDecoration(
                          _hasApiKey ? 'API Key（已保存，留空则不修改）' : 'API Key',
                        ),
                      ),
                      const SizedBox(height: 8),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _sendRecentErrors,
                        title: const Text('允许发送最近错误摘要'),
                        subtitle: const Text('关闭后，AI 只会收到当前训练内容，不会收到历史错误。'),
                        onChanged: (value) =>
                            setState(() => _sendRecentErrors = value),
                      ),
                      Text(
                        '提示：API Key 仅保存在本机安全存储，不会进入导出的 JSON。客户端直连适合个人使用，正式产品仍建议改为后端代理。',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          FilledButton.icon(
                            onPressed: _saveAiSettings,
                            icon: const Icon(Icons.save_outlined),
                            label: const Text('保存 AI 配置'),
                          ),
                          OutlinedButton.icon(
                            onPressed: _clearApiKey,
                            icon: const Icon(Icons.key_off_outlined),
                            label: const Text('清空 API Key'),
                          ),
                        ],
                      ),
                    ],
                  )
                : const Center(child: CircularProgressIndicator()),
          ),
          const SizedBox(height: 16),
          const InfoPanel(
            title: '反馈模式',
            icon: Icons.smart_toy_outlined,
            child: Text(
              '完整训练教练包含：训练前建议、训练中追问、提交后反馈、错误草稿、每日/每周复盘总结。真实 AI 失败时会回退到本地模拟，不会丢失草稿。',
            ),
          ),
          const SizedBox(height: 16),
          InfoPanel(
            title: '数据',
            icon: Icons.storage_outlined,
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton.icon(
                  onPressed: () => _export(context, ref),
                  icon: const Icon(Icons.upload_file_outlined),
                  label: const Text('导出 JSON'),
                ),
                FilledButton.tonalIcon(
                  onPressed: () => _import(context, ref),
                  icon: const Icon(Icons.download_outlined),
                  label: const Text('导入 JSON'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _confirmClear(context, ref),
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('清空本地数据'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          InfoPanel(
            title: '内置训练计划',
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
          const SizedBox(height: 16),
          const InfoPanel(
            title: '应用信息',
            icon: Icons.info_outline,
            child: Text('MindLoop 认知沟通训练器 · MVP，本地单用户版本。'),
          ),
        ],
      ),
    );
  }

  Future<void> _loadAiSettings() async {
    final settings = await ref.read(repositoryProvider).getAiSettings();
    final apiKey = await ref.read(secureAiKeyStoreProvider).readApiKey();
    if (!mounted) return;
    setState(() {
      _enabled = settings.enabled;
      _sendRecentErrors = settings.sendRecentErrors;
      _baseUrl.text = settings.baseUrl;
      _model.text = settings.model;
      _timeout.text = settings.timeoutSeconds.toString();
      _hasApiKey = apiKey.isNotEmpty;
      _loaded = true;
    });
  }

  Future<void> _saveAiSettings() async {
    final settings = AiSettings(
      enabled: _enabled,
      provider: 'openai',
      baseUrl: _baseUrl.text.trim().isEmpty
          ? AiSettings.defaults.baseUrl
          : _baseUrl.text.trim(),
      model:
          _model.text.trim().isEmpty ? AiSettings.defaults.model : _model.text.trim(),
      timeoutSeconds:
          int.tryParse(_timeout.text.trim()) ?? AiSettings.defaults.timeoutSeconds,
      sendRecentErrors: _sendRecentErrors,
    );
    await ref.read(repositoryProvider).saveAiSettings(settings);
    if (_apiKey.text.trim().isNotEmpty) {
      await ref.read(secureAiKeyStoreProvider).writeApiKey(_apiKey.text);
      _apiKey.clear();
      _hasApiKey = true;
    }
    ref.invalidate(aiSettingsProvider);
    ref.invalidate(aiCoachProvider);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('AI 配置已保存')),
      );
      setState(() {});
    }
  }

  Future<void> _clearApiKey() async {
    await ref.read(secureAiKeyStoreProvider).clearApiKey();
    ref.invalidate(aiCoachProvider);
    if (mounted) {
      setState(() {
        _hasApiKey = false;
        _apiKey.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('API Key 已清空')),
      );
    }
  }

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final json = await ref.read(repositoryProvider).exportJson();
    final path = await FilePicker.saveFile(
      dialogTitle: '导出 MindLoop 数据',
      fileName: 'mindloop-export.json',
      type: FileType.custom,
      allowedExtensions: ['json'],
      bytes: utf8.encode(json),
    );
    if (path != null) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('已导出到 $path')),
        );
      }
      return;
    }
    if (context.mounted) {
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('导出 JSON'),
          content: SizedBox(
            width: 720,
            child: SelectableText(json),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('关闭'),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _import(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (result == null || result.files.isEmpty) return;
    final file = result.files.single;
    if (file.path == null) return;
    final content = await File(file.path!).readAsString();
    await ref.read(repositoryProvider).importJson(content);
    ref.invalidate(aiSettingsProvider);
    ref.invalidate(aiCoachProvider);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('JSON 数据已导入')),
      );
    }
  }

  Future<void> _confirmClear(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('清空本地数据？'),
        content: const Text('这会删除训练、错误和复盘记录。此操作不可撤销。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('清空'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(repositoryProvider).clearAll();
    ref.invalidate(aiSettingsProvider);
    ref.invalidate(aiCoachProvider);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('本地数据已清空')),
      );
    }
  }
}
