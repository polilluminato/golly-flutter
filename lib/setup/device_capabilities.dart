import 'dart:ffi';
import 'dart:io';
import 'dart:math' as math;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:ffi/ffi.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:path/path.dart' as p;
import 'package:win32/win32.dart';

part 'device_capabilities.freezed.dart';

const int _bytesPerMb = 1024 * 1024;

@freezed
abstract class DeviceCapabilities with _$DeviceCapabilities {
  /// [freeDiskMb] is null when the free space cannot be read.
  /// [downloadedMb] is what an earlier download left on disk and the next one reuses.
  const factory DeviceCapabilities({required int totalRamMb, int? freeDiskMb, @Default(0) int downloadedMb}) =
      _DeviceCapabilities;
}

/// Reads total RAM and the free space of the volume holding [modelDirPath].
Future<DeviceCapabilities> readDeviceCapabilities(String modelDirPath) async {
  if (Platform.isAndroid) return _readAndroid();
  if (Platform.isWindows) return _readWindows(modelDirPath);
  return _readLinux(modelDirPath);
}

/// Size of a finished but not yet installed model, or of the largest partial download in [partialDir].
/// Not their sum: a forced stop leaves partial files that the next download does not reuse.
Future<int> readDownloadedMb({required String modelPath, required Directory partialDir}) async {
  // stat(), not length(): a file can be missing or vanish meanwhile, its size is then -1.
  var bytes = math.max(0, (await File(modelPath).stat()).size);
  await for (final entry in partialDir.list()) {
    // background_downloader's temp files: resumed, or deleted by flutter_edge_ai before a fresh start.
    final isPartial = p.basename(entry.path).startsWith('com.bbflight.background_downloader');
    if (entry is File && isPartial) bytes = math.max(bytes, (await entry.stat()).size);
  }
  return bytes ~/ _bytesPerMb;
}

Future<DeviceCapabilities> _readAndroid() async {
  final info = await DeviceInfoPlugin().androidInfo;
  return DeviceCapabilities(totalRamMb: info.physicalRamSize, freeDiskMb: info.freeDiskSize ~/ _bytesPerMb);
}

Future<DeviceCapabilities> _readWindows(String path) async {
  final info = await DeviceInfoPlugin().windowsInfo;
  return DeviceCapabilities(totalRamMb: info.systemMemoryInMegabytes, freeDiskMb: _windowsFreeDiskMb(path));
}

int? _windowsFreeDiskMb(String path) => using((arena) {
  final free = arena<Uint64>();
  final result = GetDiskFreeSpaceEx(arena.pcwstr(path), free, null, null);
  return result.value ? free.value ~/ _bytesPerMb : null;
});

Future<DeviceCapabilities> _readLinux(String path) async {
  final meminfo = await File('/proc/meminfo').readAsString();
  final df = await Process.run('df', ['-B1', '--output=avail', path]);
  final freeDiskMb = df.exitCode == 0 ? parseDfAvailMb(df.stdout as String) : null;
  return DeviceCapabilities(totalRamMb: parseMemTotalMb(meminfo), freeDiskMb: freeDiskMb);
}

/// Parses the `MemTotal:  <n> kB` line of /proc/meminfo into MB.
int parseMemTotalMb(String procMeminfo) {
  final match = RegExp(r'^MemTotal:\s+(\d+)\s+kB', multiLine: true).firstMatch(procMeminfo);
  if (match == null) throw const FormatException('MemTotal not found in /proc/meminfo');
  return int.parse(match.group(1)!) ~/ 1024;
}

/// Parses `df -B1 --output=avail` output (header + bytes) into MB.
int? parseDfAvailMb(String dfOutput) {
  final lines = dfOutput.trim().split('\n');
  if (lines.length < 2) return null;
  final bytes = int.tryParse(lines.last.trim());
  return bytes == null ? null : bytes ~/ _bytesPerMb;
}
