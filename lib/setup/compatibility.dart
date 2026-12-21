import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../app/env.dart';
import 'device_capabilities.dart';

part 'compatibility.freezed.dart';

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

/// Free disk only matters before the download: an installed model requires none,
/// and [downloadedMb] of a partial file already took their space.
DeviceReport reportDevice({
  required DeviceCapabilities caps,
  required bool isAndroid,
  required bool isModelInstalled,
  int downloadedMb = 0,
}) => DeviceReport(
  totalRamMb: caps.totalRamMb,
  requiredRamMb: isAndroid ? Env.minRamMbAndroid : Env.minRamMbDesktop,
  freeDiskMb: caps.freeDiskMb,
  requiredDiskMb: isModelInstalled ? 0 : math.max(0, Env.minFreeDiskMb - downloadedMb),
);
