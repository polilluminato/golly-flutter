import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// Asks before leaving a chat that is still generating: leaving stops the reply.
class LeaveGenerationGuard extends StatelessWidget {
  const LeaveGenerationGuard({
    super.key,
    required this.isGenerating,
    required this.onConfirmedLeave,
    required this.child,
  });
  final bool isGenerating;
  final Future<void> Function() onConfirmedLeave;
  final Widget child;

  Future<void> _confirmLeave(BuildContext context) async {
    if (!await _askLeave(context) || !context.mounted) return;
    await onConfirmedLeave();
    if (context.mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => PopScope<Object?>(
    canPop: !isGenerating,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) _confirmLeave(context);
    },
    child: child,
  );
}

Future<bool> _askLeave(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final isConfirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.leaveGenerationTitle),
      content: Text(l10n.leaveGenerationBody),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, true), child: Text(l10n.leaveGenerationLeave)),
        FilledButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.leaveGenerationStay)),
      ],
    ),
  );
  return isConfirmed ?? false;
}
