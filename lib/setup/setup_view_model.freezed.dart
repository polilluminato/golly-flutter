// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'setup_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SetupState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SetupState()';
}


}

/// @nodoc
class $SetupStateCopyWith<$Res>  {
$SetupStateCopyWith(SetupState _, $Res Function(SetupState) __);
}


/// Adds pattern-matching-related methods to [SetupState].
extension SetupStatePatterns on SetupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SetupChecking value)?  checking,TResult Function( SetupIncompatible value)?  incompatible,TResult Function( SetupDownloading value)?  downloading,TResult Function( SetupVerifying value)?  verifying,TResult Function( SetupFailed value)?  failed,TResult Function( SetupReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SetupChecking() when checking != null:
return checking(_that);case SetupIncompatible() when incompatible != null:
return incompatible(_that);case SetupDownloading() when downloading != null:
return downloading(_that);case SetupVerifying() when verifying != null:
return verifying(_that);case SetupFailed() when failed != null:
return failed(_that);case SetupReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SetupChecking value)  checking,required TResult Function( SetupIncompatible value)  incompatible,required TResult Function( SetupDownloading value)  downloading,required TResult Function( SetupVerifying value)  verifying,required TResult Function( SetupFailed value)  failed,required TResult Function( SetupReady value)  ready,}){
final _that = this;
switch (_that) {
case SetupChecking():
return checking(_that);case SetupIncompatible():
return incompatible(_that);case SetupDownloading():
return downloading(_that);case SetupVerifying():
return verifying(_that);case SetupFailed():
return failed(_that);case SetupReady():
return ready(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SetupChecking value)?  checking,TResult? Function( SetupIncompatible value)?  incompatible,TResult? Function( SetupDownloading value)?  downloading,TResult? Function( SetupVerifying value)?  verifying,TResult? Function( SetupFailed value)?  failed,TResult? Function( SetupReady value)?  ready,}){
final _that = this;
switch (_that) {
case SetupChecking() when checking != null:
return checking(_that);case SetupIncompatible() when incompatible != null:
return incompatible(_that);case SetupDownloading() when downloading != null:
return downloading(_that);case SetupVerifying() when verifying != null:
return verifying(_that);case SetupFailed() when failed != null:
return failed(_that);case SetupReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  checking,TResult Function( List<CompatibilityIssue> issues)?  incompatible,TResult Function( int percent)?  downloading,TResult Function( double fraction)?  verifying,TResult Function( SetupFailure reason)?  failed,TResult Function()?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SetupChecking() when checking != null:
return checking();case SetupIncompatible() when incompatible != null:
return incompatible(_that.issues);case SetupDownloading() when downloading != null:
return downloading(_that.percent);case SetupVerifying() when verifying != null:
return verifying(_that.fraction);case SetupFailed() when failed != null:
return failed(_that.reason);case SetupReady() when ready != null:
return ready();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  checking,required TResult Function( List<CompatibilityIssue> issues)  incompatible,required TResult Function( int percent)  downloading,required TResult Function( double fraction)  verifying,required TResult Function( SetupFailure reason)  failed,required TResult Function()  ready,}) {final _that = this;
switch (_that) {
case SetupChecking():
return checking();case SetupIncompatible():
return incompatible(_that.issues);case SetupDownloading():
return downloading(_that.percent);case SetupVerifying():
return verifying(_that.fraction);case SetupFailed():
return failed(_that.reason);case SetupReady():
return ready();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  checking,TResult? Function( List<CompatibilityIssue> issues)?  incompatible,TResult? Function( int percent)?  downloading,TResult? Function( double fraction)?  verifying,TResult? Function( SetupFailure reason)?  failed,TResult? Function()?  ready,}) {final _that = this;
switch (_that) {
case SetupChecking() when checking != null:
return checking();case SetupIncompatible() when incompatible != null:
return incompatible(_that.issues);case SetupDownloading() when downloading != null:
return downloading(_that.percent);case SetupVerifying() when verifying != null:
return verifying(_that.fraction);case SetupFailed() when failed != null:
return failed(_that.reason);case SetupReady() when ready != null:
return ready();case _:
  return null;

}
}

}

/// @nodoc


class SetupChecking implements SetupState {
  const SetupChecking();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupChecking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SetupState.checking()';
}


}




/// @nodoc


class SetupIncompatible implements SetupState {
  const SetupIncompatible( List<CompatibilityIssue> issues): _issues = issues;
  

 final  List<CompatibilityIssue> _issues;
 List<CompatibilityIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}


/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetupIncompatibleCopyWith<SetupIncompatible> get copyWith => _$SetupIncompatibleCopyWithImpl<SetupIncompatible>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupIncompatible&&const DeepCollectionEquality().equals(other.issues, _issues));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_issues));
}

@override
String toString() {
    return 'SetupState.incompatible(issues: $issues)';
}


}

/// @nodoc
abstract mixin class $SetupIncompatibleCopyWith<$Res> implements $SetupStateCopyWith<$Res> {
  factory $SetupIncompatibleCopyWith(SetupIncompatible value, $Res Function(SetupIncompatible) _then) = _$SetupIncompatibleCopyWithImpl;
@useResult
$Res call({
 List<CompatibilityIssue> issues
});




}
/// @nodoc
class _$SetupIncompatibleCopyWithImpl<$Res>
    implements $SetupIncompatibleCopyWith<$Res> {
  _$SetupIncompatibleCopyWithImpl(this._self, this._then);

  final SetupIncompatible _self;
  final $Res Function(SetupIncompatible) _then;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? issues = null,}) {
  return _then(SetupIncompatible(
null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<CompatibilityIssue>,
  ));
}


}

/// @nodoc


class SetupDownloading implements SetupState {
  const SetupDownloading(this.percent);
  

 final  int percent;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetupDownloadingCopyWith<SetupDownloading> get copyWith => _$SetupDownloadingCopyWithImpl<SetupDownloading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupDownloading&&(identical(other.percent, percent) || other.percent == percent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,percent);
}

@override
String toString() {
    return 'SetupState.downloading(percent: $percent)';
}


}

/// @nodoc
abstract mixin class $SetupDownloadingCopyWith<$Res> implements $SetupStateCopyWith<$Res> {
  factory $SetupDownloadingCopyWith(SetupDownloading value, $Res Function(SetupDownloading) _then) = _$SetupDownloadingCopyWithImpl;
@useResult
$Res call({
 int percent
});




}
/// @nodoc
class _$SetupDownloadingCopyWithImpl<$Res>
    implements $SetupDownloadingCopyWith<$Res> {
  _$SetupDownloadingCopyWithImpl(this._self, this._then);

  final SetupDownloading _self;
  final $Res Function(SetupDownloading) _then;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? percent = null,}) {
  return _then(SetupDownloading(
null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SetupVerifying implements SetupState {
  const SetupVerifying(this.fraction);
  

 final  double fraction;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetupVerifyingCopyWith<SetupVerifying> get copyWith => _$SetupVerifyingCopyWithImpl<SetupVerifying>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupVerifying&&(identical(other.fraction, fraction) || other.fraction == fraction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fraction);
}

@override
String toString() {
    return 'SetupState.verifying(fraction: $fraction)';
}


}

/// @nodoc
abstract mixin class $SetupVerifyingCopyWith<$Res> implements $SetupStateCopyWith<$Res> {
  factory $SetupVerifyingCopyWith(SetupVerifying value, $Res Function(SetupVerifying) _then) = _$SetupVerifyingCopyWithImpl;
@useResult
$Res call({
 double fraction
});




}
/// @nodoc
class _$SetupVerifyingCopyWithImpl<$Res>
    implements $SetupVerifyingCopyWith<$Res> {
  _$SetupVerifyingCopyWithImpl(this._self, this._then);

  final SetupVerifying _self;
  final $Res Function(SetupVerifying) _then;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fraction = null,}) {
  return _then(SetupVerifying(
null == fraction ? _self.fraction : fraction // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class SetupFailed implements SetupState {
  const SetupFailed(this.reason);
  

 final  SetupFailure reason;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetupFailedCopyWith<SetupFailed> get copyWith => _$SetupFailedCopyWithImpl<SetupFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupFailed&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'SetupState.failed(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $SetupFailedCopyWith<$Res> implements $SetupStateCopyWith<$Res> {
  factory $SetupFailedCopyWith(SetupFailed value, $Res Function(SetupFailed) _then) = _$SetupFailedCopyWithImpl;
@useResult
$Res call({
 SetupFailure reason
});




}
/// @nodoc
class _$SetupFailedCopyWithImpl<$Res>
    implements $SetupFailedCopyWith<$Res> {
  _$SetupFailedCopyWithImpl(this._self, this._then);

  final SetupFailed _self;
  final $Res Function(SetupFailed) _then;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(SetupFailed(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as SetupFailure,
  ));
}


}

/// @nodoc


class SetupReady implements SetupState {
  const SetupReady();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupReady);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SetupState.ready()';
}


}




// dart format on
