import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../routing/app_router.dart';
import 'compatibility.dart';
import 'setup_view_model.dart';

class SetupScreen extends ConsumerWidget {
  const SetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(setupViewModelProvider, (_, next) {
      if (next is SetupReady) context.go(Routes.conversations);
    });
    final state = ref.watch(setupViewModelProvider);
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(padding: const EdgeInsets.all(24), child: _SetupBody(state: state)),
        ),
      ),
    );
  }
}

class _SetupBody extends ConsumerWidget {
  const _SetupBody({required this.state});
  final SetupState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return switch (state) {
      SetupChecking() || SetupReady() => _Progress(label: l10n.setupChecking),
      SetupDownloading(:final percent) => _Progress(label: l10n.setupDownloading(percent), value: percent / 100),
      SetupVerifying(:final fraction) =>
        _Progress(label: l10n.setupVerifying((fraction * 100).round()), value: fraction),
      SetupIncompatible(:final issues) => _Incompatible(issues: issues),
      SetupFailed(:final reason) => _Failed(reason: reason),
    };
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.label, this.value});
  final String label;
  final double? value;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [LinearProgressIndicator(value: value), const SizedBox(height: 16), Text(label)],
    );
  }
}

class _Incompatible extends StatelessWidget {
  const _Incompatible({required this.issues});
  final List<CompatibilityIssue> issues;

  String _gb(int mb) => NumberFormat('0.0', 'it').format(mb / 1024);

  String _describe(AppLocalizations l10n, CompatibilityIssue issue) => switch (issue) {
    RamIssue(:final actualMb, :final requiredMb) => l10n.issueRam(_gb(actualMb), _gb(requiredMb)),
    DiskIssue(:final actualMb, :final requiredMb) => l10n.issueDisk(_gb(actualMb), _gb(requiredMb)),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.setupIncompatibleTitle, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        for (final issue in issues) Text(_describe(l10n, issue)),
        const SizedBox(height: 12),
        Text(l10n.setupIncompatibleHint),
      ],
    );
  }
}

class _Failed extends ConsumerWidget {
  const _Failed({required this.reason});
  final SetupFailure reason;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final message = switch (reason) {
      SetupFailure.download => l10n.setupFailedDownload,
      SetupFailure.hashMismatch => l10n.setupFailedHash,
      SetupFailure.unexpected => l10n.setupFailedUnexpected,
    };
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(message, textAlign: TextAlign.center),
        const SizedBox(height: 16),
        FilledButton(onPressed: () => ref.read(setupViewModelProvider.notifier).retry(), child: Text(l10n.retry)),
      ],
    );
  }
}
