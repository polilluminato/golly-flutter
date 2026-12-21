import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// A check of the setup with its outcome. The tick is an indicator, not a control.
class CheckRow extends StatelessWidget {
  const CheckRow({
    super.key,
    required this.label,
    required this.isDone,
    this.detail,
    this.progress,
    this.error,
    this.onRetry,
  });
  final String label;
  final bool isDone;
  final String? detail;

  /// From 0 to 1; null shows no bar.
  final double? progress;
  final String? error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final error = this.error;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(spacing: 16, children: [
          _buildIndicator(context),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 4, children: [
              Semantics(checked: isDone, child: Text(label, style: theme.textTheme.titleMedium)),
              if (detail case final detail?) Text(detail, style: theme.textTheme.bodySmall),
              if (error != null)
                Semantics(liveRegion: true, child: Text(error, style: TextStyle(color: theme.colorScheme.error)))
              else if (progress != null && !isDone)
                LinearProgressIndicator(value: progress),
              if (onRetry != null) TextButton(onPressed: onRetry, child: Text(AppLocalizations.of(context).retry)),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _buildIndicator(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final (icon, color) = switch ((error, isDone)) {
      (_?, _) => (Icons.error_outline, colors.error),
      (_, true) => (Icons.check_box, colors.primary),
      (_, false) => (Icons.check_box_outline_blank, colors.onSurfaceVariant),
    };
    return AnimatedSwitcher(
      duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 300),
      transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
      child: Icon(icon, key: ValueKey(icon), color: color),
    );
  }
}
