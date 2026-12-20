import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../chat/chat_screen.dart';
import '../chat/conversations_screen.dart';
import '../l10n/app_localizations.dart';

/// From this width up: NavigationRail and the conversation split view.
const double wideLayoutBreakpoint = 600;

final RegExp _chatPath = RegExp(r'^/conversations/[^/]+$');

bool isChatLocation(String path) => _chatPath.hasMatch(path);

/// Bottom NavigationBar on narrow screens, NavigationRail on wide ones.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.shell, required this.isNavigationHidden});
  final StatefulNavigationShell shell;

  /// True for a full-screen chat on narrow screens.
  final bool isNavigationHidden;

  void _goBranch(int index) => shell.goBranch(index, initialLocation: index == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final destinations = [
      (Icons.add_comment_outlined, Icons.add_comment, l10n.navNewChat),
      (Icons.chat_bubble_outline, Icons.chat_bubble, l10n.conversationsTitle),
      (Icons.settings_outlined, Icons.settings, l10n.settingsTitle),
    ];
    return LayoutBuilder(builder: (context, constraints) {
      if (constraints.maxWidth < wideLayoutBreakpoint) {
        return Scaffold(
          body: shell,
          bottomNavigationBar: isNavigationHidden
              ? null
              : NavigationBar(
                  selectedIndex: shell.currentIndex,
                  onDestinationSelected: _goBranch,
                  destinations: [
                    for (final (icon, selectedIcon, label) in destinations)
                      NavigationDestination(icon: Icon(icon), selectedIcon: Icon(selectedIcon), label: label),
                  ],
                ),
        );
      }
      return Scaffold(
        body: Row(children: [
          NavigationRail(
            selectedIndex: shell.currentIndex,
            onDestinationSelected: _goBranch,
            labelType: NavigationRailLabelType.all,
            destinations: [
              for (final (icon, selectedIcon, label) in destinations)
                NavigationRailDestination(icon: Icon(icon), selectedIcon: Icon(selectedIcon), label: Text(label)),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: shell),
        ]),
      );
    });
  }
}

/// An open conversation: full-screen chat on narrow screens, list plus chat on wide ones.
class ConversationRoute extends StatelessWidget {
  const ConversationRoute({super.key, required this.conversationId});
  final int conversationId;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => constraints.maxWidth < wideLayoutBreakpoint
        ? ChatScreen(conversationId: conversationId)
        : ConversationsScreen(selectedId: conversationId),
  );
}
