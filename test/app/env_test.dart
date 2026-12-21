import 'package:golly/app/env.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('defaults apply when no define is given', () {
    expect(Env.minRamMbAndroid, 11000);
    expect(Env.minRamMbDesktop, 15000);
    expect(Env.minFreeDiskMb, 8192);
    expect(Env.maxTokens, 8192);
    expect(Env.maxImagesPerChat, 4);
    expect(Env.isFloat32Forced, isFalse);
    expect(Env.modelSizeBytes, 0);
  });
}
