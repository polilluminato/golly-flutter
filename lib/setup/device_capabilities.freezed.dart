// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_capabilities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceCapabilities {

 int get totalRamMb; int? get freeDiskMb; int get downloadedMb;
/// Create a copy of DeviceCapabilities
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceCapabilitiesCopyWith<DeviceCapabilities> get copyWith => _$DeviceCapabilitiesCopyWithImpl<DeviceCapabilities>(this as DeviceCapabilities, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeviceCapabilities;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceCapabilities&&(identical(other.totalRamMb, _this.totalRamMb) || other.totalRamMb == _this.totalRamMb)&&(identical(other.freeDiskMb, _this.freeDiskMb) || other.freeDiskMb == _this.freeDiskMb)&&(identical(other.downloadedMb, _this.downloadedMb) || other.downloadedMb == _this.downloadedMb));
}


@override
int get hashCode {
  final _this = this as DeviceCapabilities;
  return Object.hash(runtimeType,_this.totalRamMb,_this.freeDiskMb,_this.downloadedMb);
}

@override
String toString() {
  final _this = this as DeviceCapabilities;
  return 'DeviceCapabilities(totalRamMb: ${_this.totalRamMb}, freeDiskMb: ${_this.freeDiskMb}, downloadedMb: ${_this.downloadedMb})';
}


}

/// @nodoc
abstract mixin class $DeviceCapabilitiesCopyWith<$Res>  {
  factory $DeviceCapabilitiesCopyWith(DeviceCapabilities value, $Res Function(DeviceCapabilities) _then) = _$DeviceCapabilitiesCopyWithImpl;
@useResult
$Res call({
 int totalRamMb, int? freeDiskMb, int downloadedMb
});




}
/// @nodoc
class _$DeviceCapabilitiesCopyWithImpl<$Res>
    implements $DeviceCapabilitiesCopyWith<$Res> {
  _$DeviceCapabilitiesCopyWithImpl(this._self, this._then);

  final DeviceCapabilities _self;
  final $Res Function(DeviceCapabilities) _then;

/// Create a copy of DeviceCapabilities
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalRamMb = null,Object? freeDiskMb = freezed,Object? downloadedMb = null,}) {
  return _then(DeviceCapabilities(
totalRamMb: null == totalRamMb ? _self.totalRamMb : totalRamMb // ignore: cast_nullable_to_non_nullable
as int,freeDiskMb: freezed == freeDiskMb ? _self.freeDiskMb : freeDiskMb // ignore: cast_nullable_to_non_nullable
as int?,downloadedMb: null == downloadedMb ? _self.downloadedMb : downloadedMb // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceCapabilities].
extension DeviceCapabilitiesPatterns on DeviceCapabilities {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceCapabilities value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceCapabilities() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceCapabilities value)  $default,){
final _that = this;
switch (_that) {
case _DeviceCapabilities():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceCapabilities value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceCapabilities() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalRamMb,  int? freeDiskMb,  int downloadedMb)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceCapabilities() when $default != null:
return $default(_that.totalRamMb,_that.freeDiskMb,_that.downloadedMb);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalRamMb,  int? freeDiskMb,  int downloadedMb)  $default,) {final _that = this;
switch (_that) {
case _DeviceCapabilities():
return $default(_that.totalRamMb,_that.freeDiskMb,_that.downloadedMb);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalRamMb,  int? freeDiskMb,  int downloadedMb)?  $default,) {final _that = this;
switch (_that) {
case _DeviceCapabilities() when $default != null:
return $default(_that.totalRamMb,_that.freeDiskMb,_that.downloadedMb);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceCapabilities implements DeviceCapabilities {
  const _DeviceCapabilities({required this.totalRamMb, this.freeDiskMb, this.downloadedMb = 0});
  

@override final  int totalRamMb;
@override final  int? freeDiskMb;
@override@JsonKey() final  int downloadedMb;

/// Create a copy of DeviceCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceCapabilitiesCopyWith<_DeviceCapabilities> get copyWith => __$DeviceCapabilitiesCopyWithImpl<_DeviceCapabilities>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceCapabilities&&(identical(other.totalRamMb, totalRamMb) || other.totalRamMb == totalRamMb)&&(identical(other.freeDiskMb, freeDiskMb) || other.freeDiskMb == freeDiskMb)&&(identical(other.downloadedMb, downloadedMb) || other.downloadedMb == downloadedMb));
}


@override
int get hashCode {
    return Object.hash(runtimeType,totalRamMb,freeDiskMb,downloadedMb);
}

@override
String toString() {
    return 'DeviceCapabilities(totalRamMb: $totalRamMb, freeDiskMb: $freeDiskMb, downloadedMb: $downloadedMb)';
}


}

/// @nodoc
abstract mixin class _$DeviceCapabilitiesCopyWith<$Res> implements $DeviceCapabilitiesCopyWith<$Res> {
  factory _$DeviceCapabilitiesCopyWith(_DeviceCapabilities value, $Res Function(_DeviceCapabilities) _then) = __$DeviceCapabilitiesCopyWithImpl;
@override @useResult
$Res call({
 int totalRamMb, int? freeDiskMb, int downloadedMb
});




}
/// @nodoc
class __$DeviceCapabilitiesCopyWithImpl<$Res>
    implements _$DeviceCapabilitiesCopyWith<$Res> {
  __$DeviceCapabilitiesCopyWithImpl(this._self, this._then);

  final _DeviceCapabilities _self;
  final $Res Function(_DeviceCapabilities) _then;

/// Create a copy of DeviceCapabilities
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalRamMb = null,Object? freeDiskMb = freezed,Object? downloadedMb = null,}) {
  return _then(_DeviceCapabilities(
totalRamMb: null == totalRamMb ? _self.totalRamMb : totalRamMb // ignore: cast_nullable_to_non_nullable
as int,freeDiskMb: freezed == freeDiskMb ? _self.freeDiskMb : freeDiskMb // ignore: cast_nullable_to_non_nullable
as int?,downloadedMb: null == downloadedMb ? _self.downloadedMb : downloadedMb // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
