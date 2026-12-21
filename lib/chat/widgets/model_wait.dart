import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/golly_mascot.dart';
import '../../l10n/app_localizations.dart';
import '../../llm/llm_view_model.dart';

/// Shown while the model loads into memory: the child cannot write yet.
class GollyWaking extends StatelessWidget {
  const GollyWaking({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(mainAxisSize: MainAxisSize.min, spacing: 16, children: [
      const GollyMascot(height: 160, motion: GollyMotion.breathe),
      Text(l10n.modelWakingTitle, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
      Text(l10n.modelWakingBody, textAlign: TextAlign.center),
    ]);
  }
}

class ModelLoadFailed extends ConsumerWidget {
  const ModelLoadFailed({super.key, required this.message});

  /// Technical detail, kept small for whoever has to diagnose it.
  final String message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Column(mainAxisSize: MainAxisSize.min, spacing: 16, children: [
      Text(l10n.modelLoadFailed, style: Theme.of(context).textTheme.titleMedium, textAlign: TextAlign.center),
      Text(message, style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center),
      FilledButton(onPressed: () => ref.read(llmViewModelProvider.notifier).retry(), child: Text(l10n.retry)),
    ]);
  }
}
