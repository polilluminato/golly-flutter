import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../llm/generation_metrics.dart';
import '../llm/llm_view_model.dart';

const String _noValue = '–';

/// Backend and speed of the last answer, to compare devices and models.
class DiagnosticsScreen extends ConsumerWidget {
  const DiagnosticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(llmViewModelProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.diagnostics)),
      body: switch (state) {
        LlmReady(:final info, :final lastMetrics) => ListView(children: [
          _Row(label: l10n.diagModel, value: info.modelFileName),
          _Row(label: l10n.diagBackend, value: info.isGpu ? 'GPU' : 'CPU'),
          ..._metricRows(l10n, lastMetrics),
        ]),
        _ => Center(child: Text(l10n.diagNotLoaded)),
      },
    );
  }

  List<Widget> _metricRows(AppLocalizations l10n, GenerationMetrics? metrics) {
    final format = NumberFormat('0.0', 'it');
    final ttft = metrics == null ? _noValue : l10n.diagSeconds(format.format(metrics.timeToFirstToken.inMilliseconds / 1000));
    final speed = metrics == null ? _noValue : l10n.diagTokensPerSecond(format.format(metrics.tokensPerSecond));
    return [_Row(label: l10n.diagTimeToFirstToken, value: ttft), _Row(label: l10n.diagSpeed, value: speed)];
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => ListTile(title: Text(label), trailing: Text(value));
}
