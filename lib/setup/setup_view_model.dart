import 'dart:async';
import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:path/path.dart' as p;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app/env.dart';
import 'compatibility.dart';
import 'device_capabilities.dart';
import 'model_installer.dart';
import 'sha256_file.dart' as hashing;

part 'setup_view_model.freezed.dart';
part 'setup_view_model.g.dart';

/// SharedPreferences key holding the SHA-256 that matched the installed file.
const String verifiedShaKey = 'verified_sha256';

enum SetupFailure { download, hashMismatch, unexpected }

@freezed
sealed class SetupState with _$SetupState {
  const factory SetupState.checking() = SetupChecking;
  const factory SetupState.incompatible(List<CompatibilityIssue> issues) = SetupIncompatible;
  const factory SetupState.downloading(int percent) = SetupDownloading;
  const factory SetupState.verifying(double fraction) = SetupVerifying;
  const factory SetupState.failed(SetupFailure reason) = SetupFailed;
  const factory SetupState.ready() = SetupReady;
}

@riverpod
hashing.Sha256OfFile sha256OfFile(Ref ref) => hashing.sha256OfFile;

@riverpod
Future<DeviceCapabilities> deviceCapabilities(Ref ref) async {
  final modelPath = await ref.read(modelInstallerProvider).modelPath(Env.modelFileName);
  return readDeviceCapabilities(p.dirname(modelPath));
}

@riverpod
class SetupViewModel extends _$SetupViewModel {
  ModelInstaller get _installer => ref.read(modelInstallerProvider);

  @override
  SetupState build() {
    unawaited(Future.microtask(_run));
    return const SetupState.checking();
  }

  Future<void> retry() async {
    state = const SetupState.checking();
    await _run();
  }

  Future<void> _run() async {
    try {
      await _prepare();
    } on Object {
      // Any unforeseen error must end on a screen with "Riprova", never a frozen progress bar.
      state = const SetupState.failed(SetupFailure.unexpected);
    }
  }

  Future<void> _prepare() async {
    final isInstalled = await _installer.isInstalled(Env.modelFileName);
    final caps = await ref.read(deviceCapabilitiesProvider.future);
    final result = checkCompatibility(caps: caps, isAndroid: Platform.isAndroid, isModelInstalled: isInstalled);
    if (result is Incompatible) {
      state = SetupState.incompatible(result.issues);
      return;
    }
    if (isInstalled && await _isVerified()) return _activate();
    if (!isInstalled && !await _download()) return;
    await _verify();
  }

  Future<bool> _isVerified() async =>
      (await SharedPreferences.getInstance()).getString(verifiedShaKey) == Env.modelSha256;

  Future<void> _activate() async {
    await _installer.activate(Env.modelUrl);
    state = const SetupState.ready();
  }

  Future<bool> _download() async {
    state = const SetupState.downloading(0);
    try {
      await _installer.install(url: Env.modelUrl, onProgress: (percent) => state = SetupState.downloading(percent));
      return true;
    } on Exception {
      state = const SetupState.failed(SetupFailure.download);
      return false;
    }
  }

  Future<void> _verify() async {
    state = const SetupState.verifying(0);
    final path = await _installer.modelPath(Env.modelFileName);
    final hash = await ref.read(sha256OfFileProvider)(path, onProgress: (f) => state = SetupState.verifying(f));
    final prefs = await SharedPreferences.getInstance();
    if (hash != Env.modelSha256) {
      await prefs.remove(verifiedShaKey);
      await _installer.uninstall(Env.modelFileName);
      state = const SetupState.failed(SetupFailure.hashMismatch);
      return;
    }
    await prefs.setString(verifiedShaKey, hash);
    await _activate();
  }
}
