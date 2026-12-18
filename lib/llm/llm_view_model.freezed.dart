// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'llm_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LlmState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LlmState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LlmState()';
}


}

/// @nodoc
class $LlmStateCopyWith<$Res>  {
$LlmStateCopyWith(LlmState _, $Res Function(LlmState) __);
}


/// Adds pattern-matching-related methods to [LlmState].
extension LlmStatePatterns on LlmState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LlmLoading value)?  loading,TResult Function( LlmReady value)?  ready,TResult Function( LlmFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LlmLoading() when loading != null:
return loading(_that);case LlmReady() when ready != null:
return ready(_that);case LlmFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LlmLoading value)  loading,required TResult Function( LlmReady value)  ready,required TResult Function( LlmFailed value)  failed,}){
final _that = this;
switch (_that) {
case LlmLoading():
return loading(_that);case LlmReady():
return ready(_that);case LlmFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LlmLoading value)?  loading,TResult? Function( LlmReady value)?  ready,TResult? Function( LlmFailed value)?  failed,}){
final _that = this;
switch (_that) {
case LlmLoading() when loading != null:
return loading(_that);case LlmReady() when ready != null:
return ready(_that);case LlmFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( LoadedModelInfo info,  GenerationMetrics? lastMetrics)?  ready,TResult Function( String message)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LlmLoading() when loading != null:
return loading();case LlmReady() when ready != null:
return ready(_that.info,_that.lastMetrics);case LlmFailed() when failed != null:
return failed(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( LoadedModelInfo info,  GenerationMetrics? lastMetrics)  ready,required TResult Function( String message)  failed,}) {final _that = this;
switch (_that) {
case LlmLoading():
return loading();case LlmReady():
return ready(_that.info,_that.lastMetrics);case LlmFailed():
return failed(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( LoadedModelInfo info,  GenerationMetrics? lastMetrics)?  ready,TResult? Function( String message)?  failed,}) {final _that = this;
switch (_that) {
case LlmLoading() when loading != null:
return loading();case LlmReady() when ready != null:
return ready(_that.info,_that.lastMetrics);case LlmFailed() when failed != null:
return failed(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class LlmLoading implements LlmState {
  const LlmLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LlmLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LlmState.loading()';
}


}




/// @nodoc


class LlmReady implements LlmState {
  const LlmReady(this.info, this.lastMetrics);
  

 final  LoadedModelInfo info;
 final  GenerationMetrics? lastMetrics;

/// Create a copy of LlmState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LlmReadyCopyWith<LlmReady> get copyWith => _$LlmReadyCopyWithImpl<LlmReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LlmReady&&(identical(other.info, info) || other.info == info)&&(identical(other.lastMetrics, lastMetrics) || other.lastMetrics == lastMetrics));
}


@override
int get hashCode {
    return Object.hash(runtimeType,info,lastMetrics);
}

@override
String toString() {
    return 'LlmState.ready(info: $info, lastMetrics: $lastMetrics)';
}


}

/// @nodoc
abstract mixin class $LlmReadyCopyWith<$Res> implements $LlmStateCopyWith<$Res> {
  factory $LlmReadyCopyWith(LlmReady value, $Res Function(LlmReady) _then) = _$LlmReadyCopyWithImpl;
@useResult
$Res call({
 LoadedModelInfo info, GenerationMetrics? lastMetrics
});


$LoadedModelInfoCopyWith<$Res> get info;$GenerationMetricsCopyWith<$Res>? get lastMetrics;

}
/// @nodoc
class _$LlmReadyCopyWithImpl<$Res>
    implements $LlmReadyCopyWith<$Res> {
  _$LlmReadyCopyWithImpl(this._self, this._then);

  final LlmReady _self;
  final $Res Function(LlmReady) _then;

/// Create a copy of LlmState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? info = null,Object? lastMetrics = freezed,}) {
  return _then(LlmReady(
null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as LoadedModelInfo,freezed == lastMetrics ? _self.lastMetrics : lastMetrics // ignore: cast_nullable_to_non_nullable
as GenerationMetrics?,
  ));
}

/// Create a copy of LlmState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoadedModelInfoCopyWith<$Res> get info {
  
  return $LoadedModelInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}/// Create a copy of LlmState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GenerationMetricsCopyWith<$Res>? get lastMetrics {
    if (_self.lastMetrics == null) {
    return null;
  }

  return $GenerationMetricsCopyWith<$Res>(_self.lastMetrics!, (value) {
    return _then(_self.copyWith(lastMetrics: value));
  });
}
}

/// @nodoc


class LlmFailed implements LlmState {
  const LlmFailed(this.message);
  

 final  String message;

/// Create a copy of LlmState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LlmFailedCopyWith<LlmFailed> get copyWith => _$LlmFailedCopyWithImpl<LlmFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LlmFailed&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'LlmState.failed(message: $message)';
}


}

/// @nodoc
abstract mixin class $LlmFailedCopyWith<$Res> implements $LlmStateCopyWith<$Res> {
  factory $LlmFailedCopyWith(LlmFailed value, $Res Function(LlmFailed) _then) = _$LlmFailedCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$LlmFailedCopyWithImpl<$Res>
    implements $LlmFailedCopyWith<$Res> {
  _$LlmFailedCopyWithImpl(this._self, this._then);

  final LlmFailed _self;
  final $Res Function(LlmFailed) _then;

/// Create a copy of LlmState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(LlmFailed(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
