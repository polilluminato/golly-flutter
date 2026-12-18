// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generation_metrics.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GenerationMetrics {

 Duration get timeToFirstToken; int get tokenCount; Duration get total;
/// Create a copy of GenerationMetrics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenerationMetricsCopyWith<GenerationMetrics> get copyWith => _$GenerationMetricsCopyWithImpl<GenerationMetrics>(this as GenerationMetrics, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GenerationMetrics;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GenerationMetrics&&(identical(other.timeToFirstToken, _this.timeToFirstToken) || other.timeToFirstToken == _this.timeToFirstToken)&&(identical(other.tokenCount, _this.tokenCount) || other.tokenCount == _this.tokenCount)&&(identical(other.total, _this.total) || other.total == _this.total));
}


@override
int get hashCode {
  final _this = this as GenerationMetrics;
  return Object.hash(runtimeType,_this.timeToFirstToken,_this.tokenCount,_this.total);
}

@override
String toString() {
  final _this = this as GenerationMetrics;
  return 'GenerationMetrics(timeToFirstToken: ${_this.timeToFirstToken}, tokenCount: ${_this.tokenCount}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $GenerationMetricsCopyWith<$Res>  {
  factory $GenerationMetricsCopyWith(GenerationMetrics value, $Res Function(GenerationMetrics) _then) = _$GenerationMetricsCopyWithImpl;
@useResult
$Res call({
 Duration timeToFirstToken, int tokenCount, Duration total
});




}
/// @nodoc
class _$GenerationMetricsCopyWithImpl<$Res>
    implements $GenerationMetricsCopyWith<$Res> {
  _$GenerationMetricsCopyWithImpl(this._self, this._then);

  final GenerationMetrics _self;
  final $Res Function(GenerationMetrics) _then;

/// Create a copy of GenerationMetrics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? timeToFirstToken = null,Object? tokenCount = null,Object? total = null,}) {
  return _then(GenerationMetrics(
timeToFirstToken: null == timeToFirstToken ? _self.timeToFirstToken : timeToFirstToken // ignore: cast_nullable_to_non_nullable
as Duration,tokenCount: null == tokenCount ? _self.tokenCount : tokenCount // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [GenerationMetrics].
extension GenerationMetricsPatterns on GenerationMetrics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GenerationMetrics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GenerationMetrics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GenerationMetrics value)  $default,){
final _that = this;
switch (_that) {
case _GenerationMetrics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GenerationMetrics value)?  $default,){
final _that = this;
switch (_that) {
case _GenerationMetrics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Duration timeToFirstToken,  int tokenCount,  Duration total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GenerationMetrics() when $default != null:
return $default(_that.timeToFirstToken,_that.tokenCount,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Duration timeToFirstToken,  int tokenCount,  Duration total)  $default,) {final _that = this;
switch (_that) {
case _GenerationMetrics():
return $default(_that.timeToFirstToken,_that.tokenCount,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Duration timeToFirstToken,  int tokenCount,  Duration total)?  $default,) {final _that = this;
switch (_that) {
case _GenerationMetrics() when $default != null:
return $default(_that.timeToFirstToken,_that.tokenCount,_that.total);case _:
  return null;

}
}

}

/// @nodoc


class _GenerationMetrics extends GenerationMetrics {
  const _GenerationMetrics({required this.timeToFirstToken, required this.tokenCount, required this.total}): super._();
  

@override final  Duration timeToFirstToken;
@override final  int tokenCount;
@override final  Duration total;

/// Create a copy of GenerationMetrics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GenerationMetricsCopyWith<_GenerationMetrics> get copyWith => __$GenerationMetricsCopyWithImpl<_GenerationMetrics>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GenerationMetrics&&(identical(other.timeToFirstToken, timeToFirstToken) || other.timeToFirstToken == timeToFirstToken)&&(identical(other.tokenCount, tokenCount) || other.tokenCount == tokenCount)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode {
    return Object.hash(runtimeType,timeToFirstToken,tokenCount,total);
}

@override
String toString() {
    return 'GenerationMetrics(timeToFirstToken: $timeToFirstToken, tokenCount: $tokenCount, total: $total)';
}


}

/// @nodoc
abstract mixin class _$GenerationMetricsCopyWith<$Res> implements $GenerationMetricsCopyWith<$Res> {
  factory _$GenerationMetricsCopyWith(_GenerationMetrics value, $Res Function(_GenerationMetrics) _then) = __$GenerationMetricsCopyWithImpl;
@override @useResult
$Res call({
 Duration timeToFirstToken, int tokenCount, Duration total
});




}
/// @nodoc
class __$GenerationMetricsCopyWithImpl<$Res>
    implements _$GenerationMetricsCopyWith<$Res> {
  __$GenerationMetricsCopyWithImpl(this._self, this._then);

  final _GenerationMetrics _self;
  final $Res Function(_GenerationMetrics) _then;

/// Create a copy of GenerationMetrics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timeToFirstToken = null,Object? tokenCount = null,Object? total = null,}) {
  return _then(_GenerationMetrics(
timeToFirstToken: null == timeToFirstToken ? _self.timeToFirstToken : timeToFirstToken // ignore: cast_nullable_to_non_nullable
as Duration,tokenCount: null == tokenCount ? _self.tokenCount : tokenCount // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

// dart format on
