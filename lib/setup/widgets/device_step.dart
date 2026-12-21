import 'package:material_ui/material_ui.dart';

import '../../app/env.dart';
import '../../l10n/app_localizations.dart';
import '../compatibility.dart';
import '../format_gb.dart';
import 'check_row.dart';
import 'setup_layout.dart';

/// Step 2: whether the device can hold and run the model. The download only starts from its button.
class DeviceStep extends StatelessWidget {
  const DeviceStep({
    super.key,
    required this.report,
    required this.hasError,
    required this.onDownload,
    required this.onRecheck,
  });

  /// Null while checking, or when [hasError].
  final DeviceReport? report;
  final bool hasError;
  final VoidCallback onDownload;
  final VoidCallback onRecheck;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final report = this.report;
    if (hasError) {
      return SetupLayout(
        step: 2,
        title: l10n.deviceErrorTitle,
        action: FilledButton(onPressed: onRecheck, child: Text(l10n.retry)),
        children: [Semantics(liveRegion: true, child: Text(l10n.deviceErrorBody))],
      );
    }
    if (report == null) {
      return SetupLayout(step: 2, title: l10n.deviceChecking, children: const [LinearProgressIndicator()]);
    }
    final (title, body, action) = _outcome(l10n, report);
    return SetupLayout(step: 2, title: title, action: action, children: [..._rows(l10n, report), Text(body)]);
  }

  (String, String, Widget?) _outcome(AppLocalizations l10n, DeviceReport report) {
    // RAM first: freeing disk space would not help a device that cannot run the model.
    if (!report.hasEnoughRam) return (l10n.deviceBlockedTitle, l10n.deviceBlockedBody, null);
    if (!report.hasEnoughDisk) {
      final missing = formatGbUp(report.requiredDiskMb - (report.freeDiskMb ?? 0));
      return (
        l10n.deviceDiskTitle,
        l10n.deviceDiskBody(missing),
        FilledButton(onPressed: onRecheck, child: Text(l10n.recheck)),
      );
    }
    final hint = Env.modelSizeBytes > 0
        ? l10n.downloadHintSize(formatFileSizeGb(Env.modelSizeBytes))
        : l10n.downloadHint;
    return (l10n.deviceOkTitle, hint, FilledButton(onPressed: onDownload, child: Text(l10n.downloadStart)));
  }

  List<Widget> _rows(AppLocalizations l10n, DeviceReport report) {
    final freeDiskMb = report.freeDiskMb;
    return [
      _row(l10n.deviceRam, _value(l10n, report.totalRamMb, report.requiredRamMb), report.hasEnoughRam),
      if (report.requiredDiskMb > 0)
        _row(
          l10n.deviceDisk,
          freeDiskMb == null
              ? l10n.deviceDiskUnknown(formatGb(report.requiredDiskMb))
              : _value(l10n, freeDiskMb, report.requiredDiskMb),
          report.hasEnoughDisk,
        ),
    ];
  }

  /// A value below its threshold is rounded away from it: never "8,0 GB, ne servono 8,0".
  String _value(AppLocalizations l10n, int actualMb, int requiredMb) => actualMb < requiredMb
      ? l10n.deviceValue(formatGbDown(actualMb), formatGbUp(requiredMb))
      : l10n.deviceValue(formatGb(actualMb), formatGb(requiredMb));

  Widget _row(String label, String value, bool isEnough) =>
      CheckRow(label: label, isDone: isEnough, detail: isEnough ? value : null, error: isEnough ? null : value);
}
