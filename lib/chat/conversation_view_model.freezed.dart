// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversation_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConversationState {

 String get title; String get uuid; List<ChatMessage> get messages; String get streamingText; bool get isGenerating; bool get hasGenerationError; List<String> get pendingImagePaths;
/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationStateCopyWith<ConversationState> get copyWith => _$ConversationStateCopyWithImpl<ConversationState>(this as ConversationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConversationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationState&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.uuid, _this.uuid) || other.uuid == _this.uuid)&&const DeepCollectionEquality().equals(other.messages, _this.messages)&&(identical(other.streamingText, _this.streamingText) || other.streamingText == _this.streamingText)&&(identical(other.isGenerating, _this.isGenerating) || other.isGenerating == _this.isGenerating)&&(identical(other.hasGenerationError, _this.hasGenerationError) || other.hasGenerationError == _this.hasGenerationError)&&const DeepCollectionEquality().equals(other.pendingImagePaths, _this.pendingImagePaths));
}


@override
int get hashCode {
  final _this = this as ConversationState;
  return Object.hash(runtimeType,_this.title,_this.uuid,const DeepCollectionEquality().hash(_this.messages),_this.streamingText,_this.isGenerating,_this.hasGenerationError,const DeepCollectionEquality().hash(_this.pendingImagePaths));
}

@override
String toString() {
  final _this = this as ConversationState;
  return 'ConversationState(title: ${_this.title}, uuid: ${_this.uuid}, messages: ${_this.messages}, streamingText: ${_this.streamingText}, isGenerating: ${_this.isGenerating}, hasGenerationError: ${_this.hasGenerationError}, pendingImagePaths: ${_this.pendingImagePaths})';
}


}

/// @nodoc
abstract mixin class $ConversationStateCopyWith<$Res>  {
  factory $ConversationStateCopyWith(ConversationState value, $Res Function(ConversationState) _then) = _$ConversationStateCopyWithImpl;
@useResult
$Res call({
 String title, String uuid, List<ChatMessage> messages, String streamingText, bool isGenerating, bool hasGenerationError, List<String> pendingImagePaths
});




}
/// @nodoc
class _$ConversationStateCopyWithImpl<$Res>
    implements $ConversationStateCopyWith<$Res> {
  _$ConversationStateCopyWithImpl(this._self, this._then);

  final ConversationState _self;
  final $Res Function(ConversationState) _then;

/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? uuid = null,Object? messages = null,Object? streamingText = null,Object? isGenerating = null,Object? hasGenerationError = null,Object? pendingImagePaths = null,}) {
  return _then(ConversationState(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<ChatMessage>,streamingText: null == streamingText ? _self.streamingText : streamingText // ignore: cast_nullable_to_non_nullable
as String,isGenerating: null == isGenerating ? _self.isGenerating : isGenerating // ignore: cast_nullable_to_non_nullable
as bool,hasGenerationError: null == hasGenerationError ? _self.hasGenerationError : hasGenerationError // ignore: cast_nullable_to_non_nullable
as bool,pendingImagePaths: null == pendingImagePaths ? _self.pendingImagePaths : pendingImagePaths // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConversationState].
extension ConversationStatePatterns on ConversationState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversationState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversationState value)  $default,){
final _that = this;
switch (_that) {
case _ConversationState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversationState value)?  $default,){
final _that = this;
switch (_that) {
case _ConversationState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String uuid,  List<ChatMessage> messages,  String streamingText,  bool isGenerating,  bool hasGenerationError,  List<String> pendingImagePaths)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversationState() when $default != null:
return $default(_that.title,_that.uuid,_that.messages,_that.streamingText,_that.isGenerating,_that.hasGenerationError,_that.pendingImagePaths);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String uuid,  List<ChatMessage> messages,  String streamingText,  bool isGenerating,  bool hasGenerationError,  List<String> pendingImagePaths)  $default,) {final _that = this;
switch (_that) {
case _ConversationState():
return $default(_that.title,_that.uuid,_that.messages,_that.streamingText,_that.isGenerating,_that.hasGenerationError,_that.pendingImagePaths);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String uuid,  List<ChatMessage> messages,  String streamingText,  bool isGenerating,  bool hasGenerationError,  List<String> pendingImagePaths)?  $default,) {final _that = this;
switch (_that) {
case _ConversationState() when $default != null:
return $default(_that.title,_that.uuid,_that.messages,_that.streamingText,_that.isGenerating,_that.hasGenerationError,_that.pendingImagePaths);case _:
  return null;

}
}

}

/// @nodoc


class _ConversationState extends ConversationState {
  const _ConversationState({required this.title, required this.uuid, required  List<ChatMessage> messages, this.streamingText = '', this.isGenerating = false, this.hasGenerationError = false,  List<String> pendingImagePaths = const <String>[]}): _messages = messages,_pendingImagePaths = pendingImagePaths,super._();
  

@override final  String title;
@override final  String uuid;
 final  List<ChatMessage> _messages;
@override List<ChatMessage> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

@override@JsonKey() final  String streamingText;
@override@JsonKey() final  bool isGenerating;
@override@JsonKey() final  bool hasGenerationError;
 final  List<String> _pendingImagePaths;
@override@JsonKey() List<String> get pendingImagePaths {
  if (_pendingImagePaths is EqualUnmodifiableListView) return _pendingImagePaths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pendingImagePaths);
}


/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationStateCopyWith<_ConversationState> get copyWith => __$ConversationStateCopyWithImpl<_ConversationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversationState&&(identical(other.title, title) || other.title == title)&&(identical(other.uuid, uuid) || other.uuid == uuid)&&const DeepCollectionEquality().equals(other.messages, _messages)&&(identical(other.streamingText, streamingText) || other.streamingText == streamingText)&&(identical(other.isGenerating, isGenerating) || other.isGenerating == isGenerating)&&(identical(other.hasGenerationError, hasGenerationError) || other.hasGenerationError == hasGenerationError)&&const DeepCollectionEquality().equals(other.pendingImagePaths, _pendingImagePaths));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,uuid,const DeepCollectionEquality().hash(_messages),streamingText,isGenerating,hasGenerationError,const DeepCollectionEquality().hash(_pendingImagePaths));
}

@override
String toString() {
    return 'ConversationState(title: $title, uuid: $uuid, messages: $messages, streamingText: $streamingText, isGenerating: $isGenerating, hasGenerationError: $hasGenerationError, pendingImagePaths: $pendingImagePaths)';
}


}

/// @nodoc
abstract mixin class _$ConversationStateCopyWith<$Res> implements $ConversationStateCopyWith<$Res> {
  factory _$ConversationStateCopyWith(_ConversationState value, $Res Function(_ConversationState) _then) = __$ConversationStateCopyWithImpl;
@override @useResult
$Res call({
 String title, String uuid, List<ChatMessage> messages, String streamingText, bool isGenerating, bool hasGenerationError, List<String> pendingImagePaths
});




}
/// @nodoc
class __$ConversationStateCopyWithImpl<$Res>
    implements _$ConversationStateCopyWith<$Res> {
  __$ConversationStateCopyWithImpl(this._self, this._then);

  final _ConversationState _self;
  final $Res Function(_ConversationState) _then;

/// Create a copy of ConversationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? uuid = null,Object? messages = null,Object? streamingText = null,Object? isGenerating = null,Object? hasGenerationError = null,Object? pendingImagePaths = null,}) {
  return _then(_ConversationState(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as String,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<ChatMessage>,streamingText: null == streamingText ? _self.streamingText : streamingText // ignore: cast_nullable_to_non_nullable
as String,isGenerating: null == isGenerating ? _self.isGenerating : isGenerating // ignore: cast_nullable_to_non_nullable
as bool,hasGenerationError: null == hasGenerationError ? _self.hasGenerationError : hasGenerationError // ignore: cast_nullable_to_non_nullable
as bool,pendingImagePaths: null == pendingImagePaths ? _self._pendingImagePaths : pendingImagePaths // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
