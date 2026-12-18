// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'llm_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoadedModelInfo {

 String get modelFileName; bool get isGpu;
/// Create a copy of LoadedModelInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedModelInfoCopyWith<LoadedModelInfo> get copyWith => _$LoadedModelInfoCopyWithImpl<LoadedModelInfo>(this as LoadedModelInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LoadedModelInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedModelInfo&&(identical(other.modelFileName, _this.modelFileName) || other.modelFileName == _this.modelFileName)&&(identical(other.isGpu, _this.isGpu) || other.isGpu == _this.isGpu));
}


@override
int get hashCode {
  final _this = this as LoadedModelInfo;
  return Object.hash(runtimeType,_this.modelFileName,_this.isGpu);
}

@override
String toString() {
  final _this = this as LoadedModelInfo;
  return 'LoadedModelInfo(modelFileName: ${_this.modelFileName}, isGpu: ${_this.isGpu})';
}


}

/// @nodoc
abstract mixin class $LoadedModelInfoCopyWith<$Res>  {
  factory $LoadedModelInfoCopyWith(LoadedModelInfo value, $Res Function(LoadedModelInfo) _then) = _$LoadedModelInfoCopyWithImpl;
@useResult
$Res call({
 String modelFileName, bool isGpu
});




}
/// @nodoc
class _$LoadedModelInfoCopyWithImpl<$Res>
    implements $LoadedModelInfoCopyWith<$Res> {
  _$LoadedModelInfoCopyWithImpl(this._self, this._then);

  final LoadedModelInfo _self;
  final $Res Function(LoadedModelInfo) _then;

/// Create a copy of LoadedModelInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? modelFileName = null,Object? isGpu = null,}) {
  return _then(LoadedModelInfo(
modelFileName: null == modelFileName ? _self.modelFileName : modelFileName // ignore: cast_nullable_to_non_nullable
as String,isGpu: null == isGpu ? _self.isGpu : isGpu // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LoadedModelInfo].
extension LoadedModelInfoPatterns on LoadedModelInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoadedModelInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadedModelInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoadedModelInfo value)  $default,){
final _that = this;
switch (_that) {
case _LoadedModelInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoadedModelInfo value)?  $default,){
final _that = this;
switch (_that) {
case _LoadedModelInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String modelFileName,  bool isGpu)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadedModelInfo() when $default != null:
return $default(_that.modelFileName,_that.isGpu);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String modelFileName,  bool isGpu)  $default,) {final _that = this;
switch (_that) {
case _LoadedModelInfo():
return $default(_that.modelFileName,_that.isGpu);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String modelFileName,  bool isGpu)?  $default,) {final _that = this;
switch (_that) {
case _LoadedModelInfo() when $default != null:
return $default(_that.modelFileName,_that.isGpu);case _:
  return null;

}
}

}

/// @nodoc


class _LoadedModelInfo implements LoadedModelInfo {
  const _LoadedModelInfo({required this.modelFileName, required this.isGpu});
  

@override final  String modelFileName;
@override final  bool isGpu;

/// Create a copy of LoadedModelInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedModelInfoCopyWith<_LoadedModelInfo> get copyWith => __$LoadedModelInfoCopyWithImpl<_LoadedModelInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadedModelInfo&&(identical(other.modelFileName, modelFileName) || other.modelFileName == modelFileName)&&(identical(other.isGpu, isGpu) || other.isGpu == isGpu));
}


@override
int get hashCode {
    return Object.hash(runtimeType,modelFileName,isGpu);
}

@override
String toString() {
    return 'LoadedModelInfo(modelFileName: $modelFileName, isGpu: $isGpu)';
}


}

/// @nodoc
abstract mixin class _$LoadedModelInfoCopyWith<$Res> implements $LoadedModelInfoCopyWith<$Res> {
  factory _$LoadedModelInfoCopyWith(_LoadedModelInfo value, $Res Function(_LoadedModelInfo) _then) = __$LoadedModelInfoCopyWithImpl;
@override @useResult
$Res call({
 String modelFileName, bool isGpu
});




}
/// @nodoc
class __$LoadedModelInfoCopyWithImpl<$Res>
    implements _$LoadedModelInfoCopyWith<$Res> {
  __$LoadedModelInfoCopyWithImpl(this._self, this._then);

  final _LoadedModelInfo _self;
  final $Res Function(_LoadedModelInfo) _then;

/// Create a copy of LoadedModelInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? modelFileName = null,Object? isGpu = null,}) {
  return _then(_LoadedModelInfo(
modelFileName: null == modelFileName ? _self.modelFileName : modelFileName // ignore: cast_nullable_to_non_nullable
as String,isGpu: null == isGpu ? _self.isGpu : isGpu // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
