// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversations_screen.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(conversations)
final conversationsProvider = ConversationsProvider._();

final class ConversationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ConversationSummary>>,
          List<ConversationSummary>,
          Stream<List<ConversationSummary>>
        >
    with
        $FutureModifier<List<ConversationSummary>>,
        $StreamProvider<List<ConversationSummary>> {
  ConversationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'conversationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$conversationsHash();

  @$internal
  @override
  $StreamProviderElement<List<ConversationSummary>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<ConversationSummary>> create(Ref ref) {
    return conversations(ref);
  }
}

String _$conversationsHash() => r'6c0577eb865519f265ac3d51df1f3b910b7b17f4';
