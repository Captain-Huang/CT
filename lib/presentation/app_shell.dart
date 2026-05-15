import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  static const destinations = [
    _Destination('今日', Icons.today_outlined, '/'),
    _Destination('训练', Icons.edit_note_outlined, '/training'),
    _Destination('反馈', Icons.rate_review_outlined, '/feedback'),
    _Destination('AI 对话', Icons.chat_bubble_outline, '/ai-chat'),
    _Destination('错误库', Icons.bug_report_outlined, '/errors'),
    _Destination('复盘', Icons.fact_check_outlined, '/review'),
    _Destination('能力地图', Icons.hub_outlined, '/skills'),
    _Destination('设置', Icons.settings_outlined, '/settings'),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final selectedIndex = _selectedIndex(context);
    final useRail = width >= 900;

    if (useRail) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: selectedIndex,
              extended: width >= 1180,
              minExtendedWidth: 172,
              labelType: width >= 1180
                  ? NavigationRailLabelType.none
                  : NavigationRailLabelType.all,
              onDestinationSelected: (index) {
                context.go(destinations[index].path);
              },
              destinations: [
                for (final item in destinations)
                  NavigationRailDestination(
                    icon: Icon(item.icon),
                    label: Text(item.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: child),
          ],
        ),
      );
    }

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          context.go(destinations[index].path);
        },
        destinations: [
          for (final item in destinations)
            NavigationDestination(
              icon: Icon(item.icon),
              label: item.label,
            ),
        ],
      ),
    );
  }

  int _selectedIndex(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final index = destinations.indexWhere((item) {
      if (item.path == '/') {
        return path == '/';
      }
      return path.startsWith(item.path);
    });
    return index < 0 ? 0 : index;
  }
}

class _Destination {
  const _Destination(this.label, this.icon, this.path);

  final String label;
  final IconData icon;
  final String path;
}
