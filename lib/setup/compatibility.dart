import 'package:freezed_annotation/freezed_annotation.dart';

import '../app/env.dart';
import 'device_capabilities.dart';

part 'compatibility.freezed.dart';

@freezed
sealed class CompatibilityIssue with _$CompatibilityIssue {
  const factory CompatibilityIssue.ram({required int actualMb, required int requiredMb}) = RamIssue;
  const factory CompatibilityIssue.disk({required int actualMb, required int requiredMb}) = DiskIssue;
}

@freezed
sealed class CompatibilityResult with _$CompatibilityResult {
  const factory CompatibilityResult.compatible() = Compatible;
  const factory CompatibilityResult.incompatible(List<CompatibilityIssue> issues) = Incompatible;
}

/// Free disk only matters before the first download; unknown free disk does not block.
CompatibilityResult checkCompatibility({
  required DeviceCapabilities caps,
  required bool isAndroid,
  required bool isModelInstalled,
}) {
  final requiredRamMb = isAndroid ? Env.minRamMbAndroid : Env.minRamMbDesktop;
  final freeDiskMb = caps.freeDiskMb;
  final issues = [
    if (caps.totalRamMb < requiredRamMb) CompatibilityIssue.ram(actualMb: caps.totalRamMb, requiredMb: requiredRamMb),
    if (!isModelInstalled && freeDiskMb != null && freeDiskMb < Env.minFreeDiskMb)
      CompatibilityIssue.disk(actualMb: freeDiskMb, requiredMb: Env.minFreeDiskMb),
  ];
  return issues.isEmpty ? const CompatibilityResult.compatible() : CompatibilityResult.incompatible(issues);
}

/// What the device has against what the model needs. [freeDiskMb] is null when it cannot be read.
@freezed
abstract class DeviceReport with _$DeviceReport {
  const DeviceReport._();
  const factory DeviceReport({
    required int totalRamMb,
    required int requiredRamMb,
    required int? freeDiskMb,
    required int requiredDiskMb,
  }) = _DeviceReport;

  bool get hasEnoughRam => totalRamMb >= requiredRamMb;

  /// Unknown free disk does not block.
  bool get hasEnoughDisk => (freeDiskMb ?? requiredDiskMb) >= requiredDiskMb;
  bool get canRun => hasEnoughRam && hasEnoughDisk;
}

/// Free disk only matters before the download: an installed model requires none.
DeviceReport reportDevice({
  required DeviceCapabilities caps,
  required bool isAndroid,
  required bool isModelInstalled,
}) => DeviceReport(
  totalRamMb: caps.totalRamMb,
  requiredRamMb: isAndroid ? Env.minRamMbAndroid : Env.minRamMbDesktop,
  freeDiskMb: caps.freeDiskMb,
  requiredDiskMb: isModelInstalled ? 0 : Env.minFreeDiskMb,
);
