import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:path/path.dart' as p;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app/env.dart';
import '../data/providers/database_provider.dart';
import 'compatibility.dart';
import 'device_capabilities.dart';
import 'model_installer.dart';
import 'sha256_file.dart' as hashing;

part 'setup_view_model.freezed.dart';
part 'setup_view_model.g.dart';

/// SharedPreferences key holding the SHA-256 that matched the installed file.
const String verifiedShaKey = 'verified_sha256';

/// SharedPreferences key: true once an adult accepted the conditions.
const String consentKey = 'onboarding_consent';

/// SharedPreferences key: URL of the download the user started, until it ends or fails.
const String startedDownloadKey = 'started_download';

bool get _isAndroid => defaultTargetPlatform == TargetPlatform.android;

/// Without progress for this long, the user is told to check the connection.
const Duration _stallTimeout = Duration(seconds: 30);

enum SetupFailure { deviceCheck, download, hashMismatch, unexpected }

@freezed
sealed class SetupState with _$SetupState {
  /// Launch: nothing to show yet.
  const factory SetupState.starting() = SetupStarting;
  const factory SetupState.welcome({required bool isConsentGiven}) = SetupWelcome;
  const factory SetupState.checkingDevice() = SetupCheckingDevice;
  const factory SetupState.deviceChecked(DeviceReport report) = SetupDeviceChecked;

  /// [isStalled]: no progress for a while. Android waits for a network without failing.
  const factory SetupState.downloading(int percent, {@Default(false) bool isStalled}) = SetupDownloading;
  const factory SetupState.verifying(double fraction) = SetupVerifying;
  const factory SetupState.failed(SetupFailure reason) = SetupFailed;

  /// Just installed: waits for the user to open the chat.
  const factory SetupState.installed() = SetupInstalled;

  /// Goes to the chat on its own.
  const factory SetupState.ready() = SetupReady;
}

@riverpod
hashing.Sha256OfFile sha256OfFile(Ref ref) => hashing.sha256OfFile;

@riverpod
Future<DeviceCapabilities> deviceCapabilities(Ref ref) async {
  // Read before the first await: refreshed without listeners, this provider is disposed there.
  final partialDir = ref.read(appSupportDirProvider);
  final modelPath = await ref.read(modelInstallerProvider).modelPath(Env.modelFileName);
  final caps = await readDeviceCapabilities(p.dirname(modelPath));
  // Desktop starts every download from zero and needs room to copy it: nothing to count there.
  if (!_isAndroid) return caps;
  return caps.copyWith(downloadedMb: await readDownloadedMb(modelPath: modelPath, partialDir: partialDir));
}

@riverpod
class SetupViewModel extends _$SetupViewModel {
  ModelInstaller get _installer => ref.read(modelInstallerProvider);

  @override
  SetupState build() {
    unawaited(Future.microtask(_start));
    return const SetupState.starting();
  }

  Future<void> acceptConsent() async {
    if (state is! SetupWelcome) return;
    state = const SetupState.checkingDevice();
    try {
      await (await SharedPreferences.getInstance()).setBool(consentKey, true);
    } on Object {
      state = const SetupState.failed(SetupFailure.deviceCheck);
      return;
    }
    await _continue();
  }

  void goBackToWelcome() {
    if (state case SetupDeviceChecked() || SetupFailed(reason: SetupFailure.deviceCheck)) {
      state = const SetupState.welcome(isConsentGiven: true);
    }
  }

  Future<void> recheckDevice() async {
    if (state is! SetupDeviceChecked) return;
    state = const SetupState.checkingDevice();
    await _continue();
  }

  Future<void> startDownload() async {
    final current = state;
    if (current is! SetupDeviceChecked || !current.report.canRun) return;
    state = const SetupState.downloading(0);
    await _continue(isDownloadConfirmed: true);
  }

  Future<void> retry() async {
    final current = state;
    if (current is! SetupFailed) return;
    if (current.reason == SetupFailure.deviceCheck) {
      state = const SetupState.checkingDevice();
      return _start();
    }
    state = current.reason == SetupFailure.unexpected
        ? const SetupState.verifying(0)
        : const SetupState.downloading(0);
    await _continue(isDownloadConfirmed: true);
  }

  void finish() {
    if (state is SetupInstalled) state = const SetupState.ready();
  }

  Future<void> _start() async {
    final bool isDownloadStarted;
    try {
      final prefs = await SharedPreferences.getInstance();
      isDownloadStarted = prefs.getString(startedDownloadKey) == Env.modelUrl;
      final isConsentGiven = prefs.getBool(consentKey) ?? false;
      if (!isConsentGiven) {
        state = const SetupState.welcome(isConsentGiven: false);
        return;
      }
    } on Object {
      state = const SetupState.failed(SetupFailure.deviceCheck);
      return;
    }
    // Already confirmed by the user: closing the app does not take that back.
    await _continue(isDownloadConfirmed: isDownloadStarted);
  }

  /// Goes as far as it can without the user: only a confirmed download goes past the device check.
  Future<void> _continue({bool isDownloadConfirmed = false}) async {
    // Any unforeseen error must end on a screen with "Riprova", never a frozen progress bar.
    var failure = SetupFailure.deviceCheck;
    try {
      final isInstalled = await _installer.isInstalled(Env.modelFileName);
      final caps = await ref.refresh(deviceCapabilitiesProvider.future);
      final report = reportDevice(caps: caps, isAndroid: _isAndroid, isModelInstalled: isInstalled);
      failure = SetupFailure.unexpected;
      if (!report.canRun || (!isInstalled && !isDownloadConfirmed)) {
        state = SetupState.deviceChecked(report);
        return;
      }
      if (isInstalled && await _isVerified()) return await _activate(const SetupState.ready());
      if (!isInstalled && !await _download()) return;
      await _verify();
    } on Object {
      state = SetupState.failed(failure);
    }
  }

  Future<bool> _isVerified() async =>
      (await SharedPreferences.getInstance()).getString(verifiedShaKey) == Env.modelSha256;

  Future<void> _activate(SetupState next) async {
    await _installer.activate(Env.modelUrl);
    state = next;
  }

  Future<bool> _download() async {
    Timer? stallTimer;
    void report(int percent) {
      stallTimer?.cancel();
      state = SetupState.downloading(percent);
      if (percent >= 100) return; // desktop still copies the file, without the network
      stallTimer = Timer(_stallTimeout, () {
        if (ref.mounted) state = SetupState.downloading(percent, isStalled: true);
      });
    }

    report(0);
    final prefs = await SharedPreferences.getInstance();
    try {
      await prefs.setString(startedDownloadKey, Env.modelUrl);
      await _installer.install(url: Env.modelUrl, onProgress: report);
      return true;
    } on Object {
      state = const SetupState.failed(SetupFailure.download);
      return false;
    } finally {
      stallTimer?.cancel();
      await prefs.remove(startedDownloadKey);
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
    await _activate(const SetupState.installed());
  }
}
