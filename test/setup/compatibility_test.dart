import 'package:flutter_local_ai/setup/compatibility.dart';
import 'package:flutter_local_ai/setup/device_capabilities.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  CompatibilityResult check(int ramMb, int? diskMb, {bool isAndroid = false, bool isModelInstalled = false}) =>
      checkCompatibility(
        caps: DeviceCapabilities(totalRamMb: ramMb, freeDiskMb: diskMb),
        isAndroid: isAndroid,
        isModelInstalled: isModelInstalled,
      );

  test('android under 11000 MB is incompatible for RAM', () {
    expect(
      check(7800, 50000, isAndroid: true),
      const CompatibilityResult.incompatible([CompatibilityIssue.ram(actualMb: 7800, requiredMb: 11000)]),
    );
  });

  test('desktop with 15360 MB and enough disk is compatible', () {
    expect(check(15360, 9000), const CompatibilityResult.compatible());
  });

  test('desktop under 15000 MB is incompatible for RAM', () {
    expect(
      check(8000, 9000),
      const CompatibilityResult.incompatible([CompatibilityIssue.ram(actualMb: 8000, requiredMb: 15000)]),
    );
  });

  test('low disk is ignored when model is already installed', () {
    expect(check(16000, 1000, isModelInstalled: true), const CompatibilityResult.compatible());
  });

  test('low disk blocks first install', () {
    expect(
      check(16000, 1000),
      const CompatibilityResult.incompatible([CompatibilityIssue.disk(actualMb: 1000, requiredMb: 8192)]),
    );
  });

  test('unknown free disk does not block', () {
    expect(check(16000, null), const CompatibilityResult.compatible());
  });
}
