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
mixin _$CompatibilityIssue {

 int get actualMb; int get requiredMb;
/// Create a copy of CompatibilityIssue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompatibilityIssueCopyWith<CompatibilityIssue> get copyWith => _$CompatibilityIssueCopyWithImpl<CompatibilityIssue>(this as CompatibilityIssue, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CompatibilityIssue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompatibilityIssue&&(identical(other.actualMb, _this.actualMb) || other.actualMb == _this.actualMb)&&(identical(other.requiredMb, _this.requiredMb) || other.requiredMb == _this.requiredMb));
}


@override
int get hashCode {
  final _this = this as CompatibilityIssue;
  return Object.hash(runtimeType,_this.actualMb,_this.requiredMb);
}

@override
String toString() {
  final _this = this as CompatibilityIssue;
  return 'CompatibilityIssue(actualMb: ${_this.actualMb}, requiredMb: ${_this.requiredMb})';
}


}

/// @nodoc
abstract mixin class $CompatibilityIssueCopyWith<$Res>  {
  factory $CompatibilityIssueCopyWith(CompatibilityIssue value, $Res Function(CompatibilityIssue) _then) = _$CompatibilityIssueCopyWithImpl;
@useResult
$Res call({
 int actualMb, int requiredMb
});




}
/// @nodoc
class _$CompatibilityIssueCopyWithImpl<$Res>
    implements $CompatibilityIssueCopyWith<$Res> {
  _$CompatibilityIssueCopyWithImpl(this._self, this._then);

  final CompatibilityIssue _self;
  final $Res Function(CompatibilityIssue) _then;

/// Create a copy of CompatibilityIssue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? actualMb = null,Object? requiredMb = null,}) {
  return _then(_self.copyWith(
actualMb: null == actualMb ? _self.actualMb : actualMb // ignore: cast_nullable_to_non_nullable
as int,requiredMb: null == requiredMb ? _self.requiredMb : requiredMb // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CompatibilityIssue].
extension CompatibilityIssuePatterns on CompatibilityIssue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RamIssue value)?  ram,TResult Function( DiskIssue value)?  disk,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RamIssue() when ram != null:
return ram(_that);case DiskIssue() when disk != null:
return disk(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RamIssue value)  ram,required TResult Function( DiskIssue value)  disk,}){
final _that = this;
switch (_that) {
case RamIssue():
return ram(_that);case DiskIssue():
return disk(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RamIssue value)?  ram,TResult? Function( DiskIssue value)?  disk,}){
final _that = this;
switch (_that) {
case RamIssue() when ram != null:
return ram(_that);case DiskIssue() when disk != null:
return disk(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int actualMb,  int requiredMb)?  ram,TResult Function( int actualMb,  int requiredMb)?  disk,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RamIssue() when ram != null:
return ram(_that.actualMb,_that.requiredMb);case DiskIssue() when disk != null:
return disk(_that.actualMb,_that.requiredMb);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int actualMb,  int requiredMb)  ram,required TResult Function( int actualMb,  int requiredMb)  disk,}) {final _that = this;
switch (_that) {
case RamIssue():
return ram(_that.actualMb,_that.requiredMb);case DiskIssue():
return disk(_that.actualMb,_that.requiredMb);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int actualMb,  int requiredMb)?  ram,TResult? Function( int actualMb,  int requiredMb)?  disk,}) {final _that = this;
switch (_that) {
case RamIssue() when ram != null:
return ram(_that.actualMb,_that.requiredMb);case DiskIssue() when disk != null:
return disk(_that.actualMb,_that.requiredMb);case _:
  return null;

}
}

}

/// @nodoc


class RamIssue implements CompatibilityIssue {
  const RamIssue({required this.actualMb, required this.requiredMb});
  

@override final  int actualMb;
@override final  int requiredMb;

/// Create a copy of CompatibilityIssue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RamIssueCopyWith<RamIssue> get copyWith => _$RamIssueCopyWithImpl<RamIssue>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RamIssue&&(identical(other.actualMb, actualMb) || other.actualMb == actualMb)&&(identical(other.requiredMb, requiredMb) || other.requiredMb == requiredMb));
}


@override
int get hashCode {
    return Object.hash(runtimeType,actualMb,requiredMb);
}

@override
String toString() {
    return 'CompatibilityIssue.ram(actualMb: $actualMb, requiredMb: $requiredMb)';
}


}

/// @nodoc
abstract mixin class $RamIssueCopyWith<$Res> implements $CompatibilityIssueCopyWith<$Res> {
  factory $RamIssueCopyWith(RamIssue value, $Res Function(RamIssue) _then) = _$RamIssueCopyWithImpl;
@override @useResult
$Res call({
 int actualMb, int requiredMb
});




}
/// @nodoc
class _$RamIssueCopyWithImpl<$Res>
    implements $RamIssueCopyWith<$Res> {
  _$RamIssueCopyWithImpl(this._self, this._then);

  final RamIssue _self;
  final $Res Function(RamIssue) _then;

/// Create a copy of CompatibilityIssue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? actualMb = null,Object? requiredMb = null,}) {
  return _then(RamIssue(
actualMb: null == actualMb ? _self.actualMb : actualMb // ignore: cast_nullable_to_non_nullable
as int,requiredMb: null == requiredMb ? _self.requiredMb : requiredMb // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class DiskIssue implements CompatibilityIssue {
  const DiskIssue({required this.actualMb, required this.requiredMb});
  

@override final  int actualMb;
@override final  int requiredMb;

/// Create a copy of CompatibilityIssue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiskIssueCopyWith<DiskIssue> get copyWith => _$DiskIssueCopyWithImpl<DiskIssue>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DiskIssue&&(identical(other.actualMb, actualMb) || other.actualMb == actualMb)&&(identical(other.requiredMb, requiredMb) || other.requiredMb == requiredMb));
}


@override
int get hashCode {
    return Object.hash(runtimeType,actualMb,requiredMb);
}

@override
String toString() {
    return 'CompatibilityIssue.disk(actualMb: $actualMb, requiredMb: $requiredMb)';
}


}

/// @nodoc
abstract mixin class $DiskIssueCopyWith<$Res> implements $CompatibilityIssueCopyWith<$Res> {
  factory $DiskIssueCopyWith(DiskIssue value, $Res Function(DiskIssue) _then) = _$DiskIssueCopyWithImpl;
@override @useResult
$Res call({
 int actualMb, int requiredMb
});




}
/// @nodoc
class _$DiskIssueCopyWithImpl<$Res>
    implements $DiskIssueCopyWith<$Res> {
  _$DiskIssueCopyWithImpl(this._self, this._then);

  final DiskIssue _self;
  final $Res Function(DiskIssue) _then;

/// Create a copy of CompatibilityIssue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? actualMb = null,Object? requiredMb = null,}) {
  return _then(DiskIssue(
actualMb: null == actualMb ? _self.actualMb : actualMb // ignore: cast_nullable_to_non_nullable
as int,requiredMb: null == requiredMb ? _self.requiredMb : requiredMb // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$CompatibilityResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompatibilityResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompatibilityResult()';
}


}

/// @nodoc
class $CompatibilityResultCopyWith<$Res>  {
$CompatibilityResultCopyWith(CompatibilityResult _, $Res Function(CompatibilityResult) __);
}


/// Adds pattern-matching-related methods to [CompatibilityResult].
extension CompatibilityResultPatterns on CompatibilityResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Compatible value)?  compatible,TResult Function( Incompatible value)?  incompatible,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Compatible() when compatible != null:
return compatible(_that);case Incompatible() when incompatible != null:
return incompatible(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Compatible value)  compatible,required TResult Function( Incompatible value)  incompatible,}){
final _that = this;
switch (_that) {
case Compatible():
return compatible(_that);case Incompatible():
return incompatible(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Compatible value)?  compatible,TResult? Function( Incompatible value)?  incompatible,}){
final _that = this;
switch (_that) {
case Compatible() when compatible != null:
return compatible(_that);case Incompatible() when incompatible != null:
return incompatible(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  compatible,TResult Function( List<CompatibilityIssue> issues)?  incompatible,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Compatible() when compatible != null:
return compatible();case Incompatible() when incompatible != null:
return incompatible(_that.issues);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  compatible,required TResult Function( List<CompatibilityIssue> issues)  incompatible,}) {final _that = this;
switch (_that) {
case Compatible():
return compatible();case Incompatible():
return incompatible(_that.issues);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  compatible,TResult? Function( List<CompatibilityIssue> issues)?  incompatible,}) {final _that = this;
switch (_that) {
case Compatible() when compatible != null:
return compatible();case Incompatible() when incompatible != null:
return incompatible(_that.issues);case _:
  return null;

}
}

}

/// @nodoc


class Compatible implements CompatibilityResult {
  const Compatible();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Compatible);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompatibilityResult.compatible()';
}


}




/// @nodoc


class Incompatible implements CompatibilityResult {
  const Incompatible( List<CompatibilityIssue> issues): _issues = issues;
  

 final  List<CompatibilityIssue> _issues;
 List<CompatibilityIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}


/// Create a copy of CompatibilityResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IncompatibleCopyWith<Incompatible> get copyWith => _$IncompatibleCopyWithImpl<Incompatible>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Incompatible&&const DeepCollectionEquality().equals(other.issues, _issues));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_issues));
}

@override
String toString() {
    return 'CompatibilityResult.incompatible(issues: $issues)';
}


}

/// @nodoc
abstract mixin class $IncompatibleCopyWith<$Res> implements $CompatibilityResultCopyWith<$Res> {
  factory $IncompatibleCopyWith(Incompatible value, $Res Function(Incompatible) _then) = _$IncompatibleCopyWithImpl;
@useResult
$Res call({
 List<CompatibilityIssue> issues
});




}
/// @nodoc
class _$IncompatibleCopyWithImpl<$Res>
    implements $IncompatibleCopyWith<$Res> {
  _$IncompatibleCopyWithImpl(this._self, this._then);

  final Incompatible _self;
  final $Res Function(Incompatible) _then;

/// Create a copy of CompatibilityResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? issues = null,}) {
  return _then(Incompatible(
null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<CompatibilityIssue>,
  ));
}


}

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
