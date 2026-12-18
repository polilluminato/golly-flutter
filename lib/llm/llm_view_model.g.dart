// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'llm_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads the model once for the whole app session.

@ProviderFor(LlmViewModel)
final llmViewModelProvider = LlmViewModelProvider._();

/// Loads the model once for the whole app session.
final class LlmViewModelProvider
    extends $NotifierProvider<LlmViewModel, LlmState> {
  /// Loads the model once for the whole app session.
  LlmViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'llmViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$llmViewModelHash();

  @$internal
  @override
  LlmViewModel create() => LlmViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LlmState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LlmState>(value),
    );
  }
}

String _$llmViewModelHash() => r'541976a1db91636fae11140735209082607ffa79';

/// Loads the model once for the whole app session.

abstract class _$LlmViewModel extends $Notifier<LlmState> {
  LlmState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LlmState, LlmState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LlmState, LlmState>,
              LlmState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
