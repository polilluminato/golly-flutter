import 'package:material_ui/material_ui.dart';

import '../../app/golly_mascot.dart';
import '../../l10n/app_localizations.dart';
import 'check_row.dart';
import 'setup_layout.dart';

/// Step 3: download, then verification of the file.
class InstallStep extends StatelessWidget {
  const InstallStep({
    super.key,
    required this.downloadFraction,
    required this.verifyFraction,
    this.isStalled = false,
    this.downloadError,
    this.verifyError,
    required this.onRetry,
    required this.onFinish,
  });
  final double downloadFraction;

  /// Null while waiting for the download.
  final double? verifyFraction;

  /// The download has made no progress for a while.
  final bool isStalled;
  final String? downloadError;
  final String? verifyError;
  final VoidCallback onRetry;
  final VoidCallback onFinish;

  bool get _isDownloaded => downloadFraction >= 1;
  bool get _isFinished => _isDownloaded && (verifyFraction ?? 0) >= 1;
  bool get _hasError => downloadError != null || verifyError != null;

  GollyMotion get _motion {
    if (_hasError || _isFinished) return GollyMotion.still;
    return verifyFraction == null ? GollyMotion.float : GollyMotion.scan;
  }

  String _title(AppLocalizations l10n) {
    if (_hasError) return l10n.installErrorTitle;
    if (_isFinished) return l10n.installDoneTitle;
    return verifyFraction == null ? l10n.installTitle : l10n.installVerifyingTitle;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SetupLayout(
      step: 3,
      motion: _motion,
      title: _title(l10n),
      action: FilledButton(onPressed: _isFinished ? onFinish : null, child: Text(l10n.startChatting)),
      children: [
        _row(l10n, l10n.installDownload, downloadFraction, downloadError),
        if (isStalled) Semantics(liveRegion: true, child: Text(l10n.installStalled)),
        _row(l10n, l10n.installVerify, verifyFraction, verifyError),
      ],
    );
  }

  Widget _row(AppLocalizations l10n, String label, double? fraction, String? error) {
    final isDone = error == null && (fraction ?? 0) >= 1;
    final detail = fraction == null ? l10n.installWaiting : l10n.installPercent((fraction * 100).round());
    return CheckRow(
      label: label,
      isDone: isDone,
      detail: isDone || error != null ? null : detail,
      progress: fraction,
      error: error,
      onRetry: error == null ? null : onRetry,
    );
  }
}
