// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_installer.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(modelInstaller)
final modelInstallerProvider = ModelInstallerProvider._();

final class ModelInstallerProvider
    extends $FunctionalProvider<ModelInstaller, ModelInstaller, ModelInstaller>
    with $Provider<ModelInstaller> {
  ModelInstallerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'modelInstallerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$modelInstallerHash();

  @$internal
  @override
  $ProviderElement<ModelInstaller> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ModelInstaller create(Ref ref) {
    return modelInstaller(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ModelInstaller value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ModelInstaller>(value),
    );
  }
}

String _$modelInstallerHash() => r'0d42ccc66f4c5036ac0d3c06207e31251d5ef106';
