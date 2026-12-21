import 'package:flutter_test/flutter_test.dart';
import 'package:golly/setup/compatibility.dart';
import 'package:golly/setup/device_capabilities.dart';

DeviceReport report({int ram = 16000, int? disk = 50000, bool isInstalled = false, bool isAndroid = false, int downloaded = 0}) =>
    reportDevice(
      caps: DeviceCapabilities(totalRamMb: ram, freeDiskMb: disk),
      isAndroid: isAndroid,
      isModelInstalled: isInstalled,
      downloadedMb: downloaded,
    );

void main() {
  test('exact thresholds are enough', () => expect(report(ram: 15000, disk: 8192).canRun, isTrue));
  test('one MB below the RAM threshold is not', () => expect(report(ram: 14999).hasEnoughRam, isFalse));
  test('Android has its own RAM threshold', () => expect(report(ram: 11000, isAndroid: true).canRun, isTrue));
  test('one MB below the disk threshold is not', () => expect(report(disk: 8191).hasEnoughDisk, isFalse));
  test('unknown free disk does not block', () => expect(report(disk: null).canRun, isTrue));
  test('what is already downloaded is not asked for again', () {
    expect(report(disk: 6192, downloaded: 2000).hasEnoughDisk, isTrue);
    expect(report(disk: 6191, downloaded: 2000).hasEnoughDisk, isFalse);
  });
  test('an installed model needs no free disk', () {
    expect(report(disk: 0, isInstalled: true).canRun, isTrue);
    expect(report(disk: 0, isInstalled: true).requiredDiskMb, 0);
  });
}
