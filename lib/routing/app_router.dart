import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../app/app_shell.dart';
import '../chat/conversations_screen.dart';
import '../chat/new_chat_screen.dart';
import '../settings/settings_screen.dart';
import '../setup/setup_screen.dart';

abstract final class Routes {
  static const String setup = '/setup';
  static const String newChat = '/new';
  static const String conversations = '/conversations';
  static const String settings = '/settings';
  static String conversation(int id) => '/conversations/$id';
}

final GoRouter appRouter = GoRouter(initialLocation: Routes.setup, routes: appRoutes);

/// The app's routes; tests build their own GoRouter from them.
final List<RouteBase> appRoutes = [
  GoRoute(path: Routes.setup, builder: (_, _) => const SetupScreen()),
  StatefulShellRoute.indexedStack(
    builder: (_, state, shell) => AppShell(shell: shell, isNavigationHidden: isChatLocation(state.uri.path)),
    branches: [
      StatefulShellBranch(routes: [GoRoute(path: Routes.newChat, builder: (_, _) => const NewChatScreen())]),
      StatefulShellBranch(routes: [
        GoRoute(
          path: Routes.conversations,
          builder: (_, _) => const ConversationsScreen(),
          routes: [GoRoute(path: ':id', pageBuilder: _conversationPage)],
        ),
      ]),
      StatefulShellBranch(routes: [GoRoute(path: Routes.settings, builder: (_, _) => const SettingsScreen())]),
    ],
  ),
];

/// One page type for both layouts, so a resize never replaces the route; it slides in only on narrow screens,
/// where the split view does not exist and switching chat would otherwise animate the whole view.
Page<void> _conversationPage(BuildContext context, GoRouterState state) => CustomTransitionPage<void>(
  key: state.pageKey,
  child: ConversationRoute(conversationId: int.parse(state.pathParameters['id']!)),
  transitionsBuilder: (context, animation, secondaryAnimation, child) => isWideLayout(context)
      ? child
      : Theme.of(context).pageTransitionsTheme.buildTransitions<void>(
          ModalRoute.of(context)! as PageRoute<void>,
          context,
          animation,
          secondaryAnimation,
          child,
        ),
);
