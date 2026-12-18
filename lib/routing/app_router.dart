import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../l10n/app_localizations.dart';
import '../chat/chat_screen.dart';
import '../chat/conversations_screen.dart';
import '../setup/setup_screen.dart';

abstract final class Routes {
  static const String setup = '/setup';
  static const String conversations = '/conversations';
  static const String diagnostics = '/diagnostics';
  static String conversation(int id) => '/conversations/$id';
}

final GoRouter appRouter = GoRouter(
  initialLocation: Routes.setup,
  routes: [
    GoRoute(path: Routes.setup, builder: (_, _) => const SetupScreen()),
    GoRoute(
      path: Routes.conversations,
      builder: (_, _) => const ConversationsScreen(),
      routes: [
        GoRoute(
          path: ':id',
          builder: (_, state) => ChatScreen(conversationId: int.parse(state.pathParameters['id']!)),
        ),
      ],
    ),
    GoRoute(path: Routes.diagnostics, builder: (_, _) => const _Placeholder()),
  ],
);

class _Placeholder extends StatelessWidget {
  const _Placeholder();

  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text(AppLocalizations.of(context).placeholder)));
}
