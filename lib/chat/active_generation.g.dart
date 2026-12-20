// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_generation.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Id of the conversation generating a reply, or null. One at a time: while set, the UI blocks switching chat.

@ProviderFor(ActiveGeneration)
final activeGenerationProvider = ActiveGenerationProvider._();

/// Id of the conversation generating a reply, or null. One at a time: while set, the UI blocks switching chat.
final class ActiveGenerationProvider
    extends $NotifierProvider<ActiveGeneration, int?> {
  /// Id of the conversation generating a reply, or null. One at a time: while set, the UI blocks switching chat.
  ActiveGenerationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeGenerationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeGenerationHash();

  @$internal
  @override
  ActiveGeneration create() => ActiveGeneration();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int?>(value),
    );
  }
}

String _$activeGenerationHash() => r'940760d59578d19c5f188f1b93935d484ff1a79d';

/// Id of the conversation generating a reply, or null. One at a time: while set, the UI blocks switching chat.

abstract class _$ActiveGeneration extends $Notifier<int?> {
  int? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int?, int?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int?, int?>,
              int?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
