// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'composer_draft.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The unsent text of a conversation: the chat is rebuilt when the window crosses 600dp, the draft must survive.
// shortcut: drafts of deleted conversations stay in memory until the app restarts; clear them on delete if that grows.

@ProviderFor(ComposerDraft)
final composerDraftProvider = ComposerDraftFamily._();

/// The unsent text of a conversation: the chat is rebuilt when the window crosses 600dp, the draft must survive.
// shortcut: drafts of deleted conversations stay in memory until the app restarts; clear them on delete if that grows.
final class ComposerDraftProvider
    extends $NotifierProvider<ComposerDraft, String> {
  /// The unsent text of a conversation: the chat is rebuilt when the window crosses 600dp, the draft must survive.
  // shortcut: drafts of deleted conversations stay in memory until the app restarts; clear them on delete if that grows.
  ComposerDraftProvider._({
    required ComposerDraftFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'composerDraftProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$composerDraftHash();

  @override
  String toString() {
    return r'composerDraftProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ComposerDraft create() => ComposerDraft();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ComposerDraftProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$composerDraftHash() => r'75622b50b90dd24ae95c6f98833b72a82156e55d';

/// The unsent text of a conversation: the chat is rebuilt when the window crosses 600dp, the draft must survive.
// shortcut: drafts of deleted conversations stay in memory until the app restarts; clear them on delete if that grows.

final class ComposerDraftFamily extends $Family
    with $ClassFamilyOverride<ComposerDraft, String, String, String, int> {
  ComposerDraftFamily._()
    : super(
        retry: null,
        name: r'composerDraftProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// The unsent text of a conversation: the chat is rebuilt when the window crosses 600dp, the draft must survive.
  // shortcut: drafts of deleted conversations stay in memory until the app restarts; clear them on delete if that grows.

  ComposerDraftProvider call(int conversationId) =>
      ComposerDraftProvider._(argument: conversationId, from: this);

  @override
  String toString() => r'composerDraftProvider';
}

/// The unsent text of a conversation: the chat is rebuilt when the window crosses 600dp, the draft must survive.
// shortcut: drafts of deleted conversations stay in memory until the app restarts; clear them on delete if that grows.

abstract class _$ComposerDraft extends $Notifier<String> {
  late final _$args = ref.$arg as int;
  int get conversationId => _$args;

  String build(int conversationId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
