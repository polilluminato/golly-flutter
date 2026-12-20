import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../chat/active_generation.dart';
import '../chat/chat_screen.dart';
import '../chat/conversations_screen.dart';
import '../l10n/app_localizations.dart';

/// From this window width up: NavigationRail and the conversation split view.
const double wideLayoutBreakpoint = 600;

/// Measured on the window, not the shell body: the rail must not shift the split threshold.
bool isWideLayout(BuildContext context) => MediaQuery.sizeOf(context).width >= wideLayoutBreakpoint;

final RegExp _chatPath = RegExp(r'^/conversations/[^/]+$');

bool isChatLocation(String path) => _chatPath.hasMatch(path);

/// Bottom NavigationBar on narrow screens, NavigationRail on wide ones.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell, required this.isNavigationHidden});
  final StatefulNavigationShell shell;

  /// True for a full-screen chat on narrow screens.
  final bool isNavigationHidden;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    // Re-tapping the current tab resets it, except while generating: that would close the chat and cut the reply.
    final canReset = ref.watch(activeGenerationProvider) == null;
    void goBranch(int index) => shell.goBranch(index, initialLocation: canReset && index == shell.currentIndex);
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
                  onDestinationSelected: goBranch,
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
            onDestinationSelected: goBranch,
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
  Widget build(BuildContext context) => isWideLayout(context)
      ? ConversationsScreen(selectedId: conversationId)
      : ChatScreen(conversationId: conversationId);
}
