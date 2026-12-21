import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../routing/app_router.dart';
import 'compatibility.dart';
import 'setup_view_model.dart';
import 'widgets/device_step.dart';
import 'widgets/install_step.dart';
import 'widgets/welcome_step.dart';

/// The onboarding: shows the step of the current setup state, then opens the chat.
class SetupScreen extends ConsumerWidget {
  const SetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(setupViewModelProvider, (_, next) {
      if (next is SetupReady) context.go(Routes.newChat);
    });
    final state = ref.watch(setupViewModelProvider);
    final isDeviceStep = switch (state) {
      SetupCheckingDevice() || SetupDeviceChecked() || SetupFailed(reason: SetupFailure.deviceCheck) => true,
      _ => false,
    };
    return PopScope(
      canPop: !isDeviceStep,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) ref.read(setupViewModelProvider.notifier).goBackToWelcome();
      },
      child: _buildStep(context, ref, state),
    );
  }

  Widget _buildStep(BuildContext context, WidgetRef ref, SetupState state) {
    final l10n = AppLocalizations.of(context);
    final viewModel = ref.read(setupViewModelProvider.notifier);
    return switch (state) {
      SetupStarting() || SetupReady() => const Scaffold(body: Center(child: CircularProgressIndicator())),
      SetupWelcome(:final isConsentGiven) =>
        WelcomeStep(isConsentGiven: isConsentGiven, onAccepted: viewModel.acceptConsent),
      SetupCheckingDevice() => _deviceStep(viewModel),
      SetupDeviceChecked(:final report) => _deviceStep(viewModel, report: report),
      SetupDownloading(:final percent, :final isStalled) =>
        _installStep(viewModel, download: percent / 100, isStalled: isStalled),
      // Only SetupInstalled reaches 1: at the end of the hash the model still has to be activated.
      SetupVerifying(:final fraction) => _installStep(viewModel, download: 1, verify: math.min(fraction, 0.99)),
      SetupInstalled() => _installStep(viewModel, download: 1, verify: 1),
      SetupFailed(:final reason) => switch (reason) {
        SetupFailure.deviceCheck => _deviceStep(viewModel, hasError: true),
        SetupFailure.download => _installStep(viewModel, download: 0, downloadError: l10n.setupFailedDownload),
        SetupFailure.hashMismatch => _installStep(viewModel, download: 0, verifyError: l10n.setupFailedHash),
        SetupFailure.unexpected => _installStep(viewModel, download: 1, verifyError: l10n.setupFailedUnexpected),
      },
    };
  }

  Widget _deviceStep(SetupViewModel viewModel, {DeviceReport? report, bool hasError = false}) => DeviceStep(
    report: report,
    hasError: hasError,
    onDownload: viewModel.startDownload,
    onRecheck: hasError ? viewModel.retry : viewModel.recheckDevice,
  );

  Widget _installStep(
    SetupViewModel viewModel, {
    required double download,
    double? verify,
    bool isStalled = false,
    String? downloadError,
    String? verifyError,
  }) => InstallStep(
    downloadFraction: download,
    verifyFraction: verify,
    isStalled: isStalled,
    downloadError: downloadError,
    verifyError: verifyError,
    onRetry: viewModel.retry,
    onFinish: viewModel.finish,
  );
}
