import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/training_content.dart';
import '../providers.dart';
import '../widgets/common.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PageScaffold(
      title: '设置',
      child: ListView(
        children: [
          InfoPanel(
            title: '反馈模式',
            icon: Icons.psychology_alt_outlined,
            child: const Text(
              '当前使用本地模拟 AI 反馈：它会检查回答是否具体、是否形成行动、是否存在重复错误。代码中已保留 AiFeedbackService 接口，后续可以替换为真实 AI API。',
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
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('本地数据已清空')),
      );
    }
  }
}
