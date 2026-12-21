// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setup_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sha256OfFile)
final sha256OfFileProvider = Sha256OfFileProvider._();

final class Sha256OfFileProvider
    extends
        $FunctionalProvider<
          hashing.Sha256OfFile,
          hashing.Sha256OfFile,
          hashing.Sha256OfFile
        >
    with $Provider<hashing.Sha256OfFile> {
  Sha256OfFileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sha256OfFileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sha256OfFileHash();

  @$internal
  @override
  $ProviderElement<hashing.Sha256OfFile> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  hashing.Sha256OfFile create(Ref ref) {
    return sha256OfFile(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(hashing.Sha256OfFile value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<hashing.Sha256OfFile>(value),
    );
  }
}

String _$sha256OfFileHash() => r'62f51e86d5680283fab6ae30fc3bbb27a48a3037';

@ProviderFor(deviceCapabilities)
final deviceCapabilitiesProvider = DeviceCapabilitiesProvider._();

final class DeviceCapabilitiesProvider
    extends
        $FunctionalProvider<
          AsyncValue<DeviceCapabilities>,
          DeviceCapabilities,
          FutureOr<DeviceCapabilities>
        >
    with
        $FutureModifier<DeviceCapabilities>,
        $FutureProvider<DeviceCapabilities> {
  DeviceCapabilitiesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceCapabilitiesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceCapabilitiesHash();

  @$internal
  @override
  $FutureProviderElement<DeviceCapabilities> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DeviceCapabilities> create(Ref ref) {
    return deviceCapabilities(ref);
  }
}

String _$deviceCapabilitiesHash() =>
    r'70138ea69370441bca1e145a89686a0e0580e9f8';

@ProviderFor(SetupViewModel)
final setupViewModelProvider = SetupViewModelProvider._();

final class SetupViewModelProvider
    extends $NotifierProvider<SetupViewModel, SetupState> {
  SetupViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'setupViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$setupViewModelHash();

  @$internal
  @override
  SetupViewModel create() => SetupViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SetupState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SetupState>(value),
    );
  }
}

String _$setupViewModelHash() => r'81457a6f8b0ec37a99ad107b7eddc3b31c9bc9cd';

abstract class _$SetupViewModel extends $Notifier<SetupState> {
  SetupState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SetupState, SetupState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SetupState, SetupState>,
              SetupState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
