// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ConversationViewModel)
final conversationViewModelProvider = ConversationViewModelFamily._();

final class ConversationViewModelProvider
    extends $AsyncNotifierProvider<ConversationViewModel, ConversationState> {
  ConversationViewModelProvider._({
    required ConversationViewModelFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'conversationViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$conversationViewModelHash();

  @override
  String toString() {
    return r'conversationViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ConversationViewModel create() => ConversationViewModel();

  @override
  bool operator ==(Object other) {
    return other is ConversationViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$conversationViewModelHash() =>
    r'182569386921b137352997b827000eaabd911059';

final class ConversationViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          ConversationViewModel,
          AsyncValue<ConversationState>,
          ConversationState,
          FutureOr<ConversationState>,
          int
        > {
  ConversationViewModelFamily._()
    : super(
        retry: null,
        name: r'conversationViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ConversationViewModelProvider call(int conversationId) =>
      ConversationViewModelProvider._(argument: conversationId, from: this);

  @override
  String toString() => r'conversationViewModelProvider';
}

abstract class _$ConversationViewModel
    extends $AsyncNotifier<ConversationState> {
  late final _$args = ref.$arg as int;
  int get conversationId => _$args;

  FutureOr<ConversationState> build(int conversationId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<ConversationState>, ConversationState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ConversationState>, ConversationState>,
              AsyncValue<ConversationState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
