// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'compatibility.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceReport {

 int get totalRamMb; int get requiredRamMb; int? get freeDiskMb; int get requiredDiskMb;
/// Create a copy of DeviceReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceReportCopyWith<DeviceReport> get copyWith => _$DeviceReportCopyWithImpl<DeviceReport>(this as DeviceReport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeviceReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceReport&&(identical(other.totalRamMb, _this.totalRamMb) || other.totalRamMb == _this.totalRamMb)&&(identical(other.requiredRamMb, _this.requiredRamMb) || other.requiredRamMb == _this.requiredRamMb)&&(identical(other.freeDiskMb, _this.freeDiskMb) || other.freeDiskMb == _this.freeDiskMb)&&(identical(other.requiredDiskMb, _this.requiredDiskMb) || other.requiredDiskMb == _this.requiredDiskMb));
}


@override
int get hashCode {
  final _this = this as DeviceReport;
  return Object.hash(runtimeType,_this.totalRamMb,_this.requiredRamMb,_this.freeDiskMb,_this.requiredDiskMb);
}

@override
String toString() {
  final _this = this as DeviceReport;
  return 'DeviceReport(totalRamMb: ${_this.totalRamMb}, requiredRamMb: ${_this.requiredRamMb}, freeDiskMb: ${_this.freeDiskMb}, requiredDiskMb: ${_this.requiredDiskMb})';
}


}

/// @nodoc
abstract mixin class $DeviceReportCopyWith<$Res>  {
  factory $DeviceReportCopyWith(DeviceReport value, $Res Function(DeviceReport) _then) = _$DeviceReportCopyWithImpl;
@useResult
$Res call({
 int totalRamMb, int requiredRamMb, int? freeDiskMb, int requiredDiskMb
});




}
/// @nodoc
class _$DeviceReportCopyWithImpl<$Res>
    implements $DeviceReportCopyWith<$Res> {
  _$DeviceReportCopyWithImpl(this._self, this._then);

  final DeviceReport _self;
  final $Res Function(DeviceReport) _then;

/// Create a copy of DeviceReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalRamMb = null,Object? requiredRamMb = null,Object? freeDiskMb = freezed,Object? requiredDiskMb = null,}) {
  return _then(DeviceReport(
totalRamMb: null == totalRamMb ? _self.totalRamMb : totalRamMb // ignore: cast_nullable_to_non_nullable
as int,requiredRamMb: null == requiredRamMb ? _self.requiredRamMb : requiredRamMb // ignore: cast_nullable_to_non_nullable
as int,freeDiskMb: freezed == freeDiskMb ? _self.freeDiskMb : freeDiskMb // ignore: cast_nullable_to_non_nullable
as int?,requiredDiskMb: null == requiredDiskMb ? _self.requiredDiskMb : requiredDiskMb // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceReport].
extension DeviceReportPatterns on DeviceReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceReport value)  $default,){
final _that = this;
switch (_that) {
case _DeviceReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceReport value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalRamMb,  int requiredRamMb,  int? freeDiskMb,  int requiredDiskMb)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceReport() when $default != null:
return $default(_that.totalRamMb,_that.requiredRamMb,_that.freeDiskMb,_that.requiredDiskMb);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalRamMb,  int requiredRamMb,  int? freeDiskMb,  int requiredDiskMb)  $default,) {final _that = this;
switch (_that) {
case _DeviceReport():
return $default(_that.totalRamMb,_that.requiredRamMb,_that.freeDiskMb,_that.requiredDiskMb);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalRamMb,  int requiredRamMb,  int? freeDiskMb,  int requiredDiskMb)?  $default,) {final _that = this;
switch (_that) {
case _DeviceReport() when $default != null:
return $default(_that.totalRamMb,_that.requiredRamMb,_that.freeDiskMb,_that.requiredDiskMb);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceReport extends DeviceReport {
  const _DeviceReport({required this.totalRamMb, required this.requiredRamMb, required this.freeDiskMb, required this.requiredDiskMb}): super._();
  

@override final  int totalRamMb;
@override final  int requiredRamMb;
@override final  int? freeDiskMb;
@override final  int requiredDiskMb;

/// Create a copy of DeviceReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceReportCopyWith<_DeviceReport> get copyWith => __$DeviceReportCopyWithImpl<_DeviceReport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceReport&&(identical(other.totalRamMb, totalRamMb) || other.totalRamMb == totalRamMb)&&(identical(other.requiredRamMb, requiredRamMb) || other.requiredRamMb == requiredRamMb)&&(identical(other.freeDiskMb, freeDiskMb) || other.freeDiskMb == freeDiskMb)&&(identical(other.requiredDiskMb, requiredDiskMb) || other.requiredDiskMb == requiredDiskMb));
}


@override
int get hashCode {
    return Object.hash(runtimeType,totalRamMb,requiredRamMb,freeDiskMb,requiredDiskMb);
}

@override
String toString() {
    return 'DeviceReport(totalRamMb: $totalRamMb, requiredRamMb: $requiredRamMb, freeDiskMb: $freeDiskMb, requiredDiskMb: $requiredDiskMb)';
}


}

/// @nodoc
abstract mixin class _$DeviceReportCopyWith<$Res> implements $DeviceReportCopyWith<$Res> {
  factory _$DeviceReportCopyWith(_DeviceReport value, $Res Function(_DeviceReport) _then) = __$DeviceReportCopyWithImpl;
@override @useResult
$Res call({
 int totalRamMb, int requiredRamMb, int? freeDiskMb, int requiredDiskMb
});




}
/// @nodoc
class __$DeviceReportCopyWithImpl<$Res>
    implements _$DeviceReportCopyWith<$Res> {
  __$DeviceReportCopyWithImpl(this._self, this._then);

  final _DeviceReport _self;
  final $Res Function(_DeviceReport) _then;

/// Create a copy of DeviceReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalRamMb = null,Object? requiredRamMb = null,Object? freeDiskMb = freezed,Object? requiredDiskMb = null,}) {
  return _then(_DeviceReport(
totalRamMb: null == totalRamMb ? _self.totalRamMb : totalRamMb // ignore: cast_nullable_to_non_nullable
as int,requiredRamMb: null == requiredRamMb ? _self.requiredRamMb : requiredRamMb // ignore: cast_nullable_to_non_nullable
as int,freeDiskMb: freezed == freeDiskMb ? _self.freeDiskMb : freeDiskMb // ignore: cast_nullable_to_non_nullable
as int?,requiredDiskMb: null == requiredDiskMb ? _self.requiredDiskMb : requiredDiskMb // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
