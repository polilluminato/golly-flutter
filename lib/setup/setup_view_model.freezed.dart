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
mixin _$SetupState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SetupState'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SetupStarting value)?  starting,TResult Function( SetupWelcome value)?  welcome,TResult Function( SetupCheckingDevice value)?  checkingDevice,TResult Function( SetupDeviceChecked value)?  deviceChecked,TResult Function( SetupDownloading value)?  downloading,TResult Function( SetupVerifying value)?  verifying,TResult Function( SetupFailed value)?  failed,TResult Function( SetupInstalled value)?  installed,TResult Function( SetupReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SetupStarting() when starting != null:
return starting(_that);case SetupWelcome() when welcome != null:
return welcome(_that);case SetupCheckingDevice() when checkingDevice != null:
return checkingDevice(_that);case SetupDeviceChecked() when deviceChecked != null:
return deviceChecked(_that);case SetupDownloading() when downloading != null:
return downloading(_that);case SetupVerifying() when verifying != null:
return verifying(_that);case SetupFailed() when failed != null:
return failed(_that);case SetupInstalled() when installed != null:
return installed(_that);case SetupReady() when ready != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SetupStarting value)  starting,required TResult Function( SetupWelcome value)  welcome,required TResult Function( SetupCheckingDevice value)  checkingDevice,required TResult Function( SetupDeviceChecked value)  deviceChecked,required TResult Function( SetupDownloading value)  downloading,required TResult Function( SetupVerifying value)  verifying,required TResult Function( SetupFailed value)  failed,required TResult Function( SetupInstalled value)  installed,required TResult Function( SetupReady value)  ready,}){
final _that = this;
switch (_that) {
case SetupStarting():
return starting(_that);case SetupWelcome():
return welcome(_that);case SetupCheckingDevice():
return checkingDevice(_that);case SetupDeviceChecked():
return deviceChecked(_that);case SetupDownloading():
return downloading(_that);case SetupVerifying():
return verifying(_that);case SetupFailed():
return failed(_that);case SetupInstalled():
return installed(_that);case SetupReady():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SetupStarting value)?  starting,TResult? Function( SetupWelcome value)?  welcome,TResult? Function( SetupCheckingDevice value)?  checkingDevice,TResult? Function( SetupDeviceChecked value)?  deviceChecked,TResult? Function( SetupDownloading value)?  downloading,TResult? Function( SetupVerifying value)?  verifying,TResult? Function( SetupFailed value)?  failed,TResult? Function( SetupInstalled value)?  installed,TResult? Function( SetupReady value)?  ready,}){
final _that = this;
switch (_that) {
case SetupStarting() when starting != null:
return starting(_that);case SetupWelcome() when welcome != null:
return welcome(_that);case SetupCheckingDevice() when checkingDevice != null:
return checkingDevice(_that);case SetupDeviceChecked() when deviceChecked != null:
return deviceChecked(_that);case SetupDownloading() when downloading != null:
return downloading(_that);case SetupVerifying() when verifying != null:
return verifying(_that);case SetupFailed() when failed != null:
return failed(_that);case SetupInstalled() when installed != null:
return installed(_that);case SetupReady() when ready != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  starting,TResult Function( bool isConsentGiven)?  welcome,TResult Function()?  checkingDevice,TResult Function( DeviceReport report)?  deviceChecked,TResult Function( int percent,  bool isStalled)?  downloading,TResult Function( double fraction)?  verifying,TResult Function( SetupFailure reason)?  failed,TResult Function()?  installed,TResult Function()?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SetupStarting() when starting != null:
return starting();case SetupWelcome() when welcome != null:
return welcome(_that.isConsentGiven);case SetupCheckingDevice() when checkingDevice != null:
return checkingDevice();case SetupDeviceChecked() when deviceChecked != null:
return deviceChecked(_that.report);case SetupDownloading() when downloading != null:
return downloading(_that.percent,_that.isStalled);case SetupVerifying() when verifying != null:
return verifying(_that.fraction);case SetupFailed() when failed != null:
return failed(_that.reason);case SetupInstalled() when installed != null:
return installed();case SetupReady() when ready != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  starting,required TResult Function( bool isConsentGiven)  welcome,required TResult Function()  checkingDevice,required TResult Function( DeviceReport report)  deviceChecked,required TResult Function( int percent,  bool isStalled)  downloading,required TResult Function( double fraction)  verifying,required TResult Function( SetupFailure reason)  failed,required TResult Function()  installed,required TResult Function()  ready,}) {final _that = this;
switch (_that) {
case SetupStarting():
return starting();case SetupWelcome():
return welcome(_that.isConsentGiven);case SetupCheckingDevice():
return checkingDevice();case SetupDeviceChecked():
return deviceChecked(_that.report);case SetupDownloading():
return downloading(_that.percent,_that.isStalled);case SetupVerifying():
return verifying(_that.fraction);case SetupFailed():
return failed(_that.reason);case SetupInstalled():
return installed();case SetupReady():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  starting,TResult? Function( bool isConsentGiven)?  welcome,TResult? Function()?  checkingDevice,TResult? Function( DeviceReport report)?  deviceChecked,TResult? Function( int percent,  bool isStalled)?  downloading,TResult? Function( double fraction)?  verifying,TResult? Function( SetupFailure reason)?  failed,TResult? Function()?  installed,TResult? Function()?  ready,}) {final _that = this;
switch (_that) {
case SetupStarting() when starting != null:
return starting();case SetupWelcome() when welcome != null:
return welcome(_that.isConsentGiven);case SetupCheckingDevice() when checkingDevice != null:
return checkingDevice();case SetupDeviceChecked() when deviceChecked != null:
return deviceChecked(_that.report);case SetupDownloading() when downloading != null:
return downloading(_that.percent,_that.isStalled);case SetupVerifying() when verifying != null:
return verifying(_that.fraction);case SetupFailed() when failed != null:
return failed(_that.reason);case SetupInstalled() when installed != null:
return installed();case SetupReady() when ready != null:
return ready();case _:
  return null;

}
}

}

/// @nodoc


class SetupStarting with DiagnosticableTreeMixin implements SetupState {
  const SetupStarting();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SetupState.starting'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupStarting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SetupState.starting()';
}


}




/// @nodoc


class SetupWelcome with DiagnosticableTreeMixin implements SetupState {
  const SetupWelcome({required this.isConsentGiven});
  

 final  bool isConsentGiven;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetupWelcomeCopyWith<SetupWelcome> get copyWith => _$SetupWelcomeCopyWithImpl<SetupWelcome>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SetupState.welcome'))
    ..add(DiagnosticsProperty('isConsentGiven', isConsentGiven));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupWelcome&&(identical(other.isConsentGiven, isConsentGiven) || other.isConsentGiven == isConsentGiven));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isConsentGiven);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SetupState.welcome(isConsentGiven: $isConsentGiven)';
}


}

/// @nodoc
abstract mixin class $SetupWelcomeCopyWith<$Res> implements $SetupStateCopyWith<$Res> {
  factory $SetupWelcomeCopyWith(SetupWelcome value, $Res Function(SetupWelcome) _then) = _$SetupWelcomeCopyWithImpl;
@useResult
$Res call({
 bool isConsentGiven
});




}
/// @nodoc
class _$SetupWelcomeCopyWithImpl<$Res>
    implements $SetupWelcomeCopyWith<$Res> {
  _$SetupWelcomeCopyWithImpl(this._self, this._then);

  final SetupWelcome _self;
  final $Res Function(SetupWelcome) _then;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isConsentGiven = null,}) {
  return _then(SetupWelcome(
isConsentGiven: null == isConsentGiven ? _self.isConsentGiven : isConsentGiven // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SetupCheckingDevice with DiagnosticableTreeMixin implements SetupState {
  const SetupCheckingDevice();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SetupState.checkingDevice'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupCheckingDevice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SetupState.checkingDevice()';
}


}




/// @nodoc


class SetupDeviceChecked with DiagnosticableTreeMixin implements SetupState {
  const SetupDeviceChecked(this.report);
  

 final  DeviceReport report;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetupDeviceCheckedCopyWith<SetupDeviceChecked> get copyWith => _$SetupDeviceCheckedCopyWithImpl<SetupDeviceChecked>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SetupState.deviceChecked'))
    ..add(DiagnosticsProperty('report', report));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupDeviceChecked&&(identical(other.report, report) || other.report == report));
}


@override
int get hashCode {
    return Object.hash(runtimeType,report);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SetupState.deviceChecked(report: $report)';
}


}

/// @nodoc
abstract mixin class $SetupDeviceCheckedCopyWith<$Res> implements $SetupStateCopyWith<$Res> {
  factory $SetupDeviceCheckedCopyWith(SetupDeviceChecked value, $Res Function(SetupDeviceChecked) _then) = _$SetupDeviceCheckedCopyWithImpl;
@useResult
$Res call({
 DeviceReport report
});


$DeviceReportCopyWith<$Res> get report;

}
/// @nodoc
class _$SetupDeviceCheckedCopyWithImpl<$Res>
    implements $SetupDeviceCheckedCopyWith<$Res> {
  _$SetupDeviceCheckedCopyWithImpl(this._self, this._then);

  final SetupDeviceChecked _self;
  final $Res Function(SetupDeviceChecked) _then;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? report = null,}) {
  return _then(SetupDeviceChecked(
null == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as DeviceReport,
  ));
}

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceReportCopyWith<$Res> get report {
  
  return $DeviceReportCopyWith<$Res>(_self.report, (value) {
    return _then(_self.copyWith(report: value));
  });
}
}

/// @nodoc


class SetupDownloading with DiagnosticableTreeMixin implements SetupState {
  const SetupDownloading(this.percent, {this.isStalled = false});
  

 final  int percent;
@JsonKey() final  bool isStalled;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetupDownloadingCopyWith<SetupDownloading> get copyWith => _$SetupDownloadingCopyWithImpl<SetupDownloading>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SetupState.downloading'))
    ..add(DiagnosticsProperty('percent', percent))..add(DiagnosticsProperty('isStalled', isStalled));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupDownloading&&(identical(other.percent, percent) || other.percent == percent)&&(identical(other.isStalled, isStalled) || other.isStalled == isStalled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,percent,isStalled);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SetupState.downloading(percent: $percent, isStalled: $isStalled)';
}


}

/// @nodoc
abstract mixin class $SetupDownloadingCopyWith<$Res> implements $SetupStateCopyWith<$Res> {
  factory $SetupDownloadingCopyWith(SetupDownloading value, $Res Function(SetupDownloading) _then) = _$SetupDownloadingCopyWithImpl;
@useResult
$Res call({
 int percent, bool isStalled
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
@pragma('vm:prefer-inline') $Res call({Object? percent = null,Object? isStalled = null,}) {
  return _then(SetupDownloading(
null == percent ? _self.percent : percent // ignore: cast_nullable_to_non_nullable
as int,isStalled: null == isStalled ? _self.isStalled : isStalled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SetupVerifying with DiagnosticableTreeMixin implements SetupState {
  const SetupVerifying(this.fraction);
  

 final  double fraction;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetupVerifyingCopyWith<SetupVerifying> get copyWith => _$SetupVerifyingCopyWithImpl<SetupVerifying>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SetupState.verifying'))
    ..add(DiagnosticsProperty('fraction', fraction));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupVerifying&&(identical(other.fraction, fraction) || other.fraction == fraction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fraction);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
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


class SetupFailed with DiagnosticableTreeMixin implements SetupState {
  const SetupFailed(this.reason);
  

 final  SetupFailure reason;

/// Create a copy of SetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetupFailedCopyWith<SetupFailed> get copyWith => _$SetupFailedCopyWithImpl<SetupFailed>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SetupState.failed'))
    ..add(DiagnosticsProperty('reason', reason));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupFailed&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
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


class SetupInstalled with DiagnosticableTreeMixin implements SetupState {
  const SetupInstalled();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SetupState.installed'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupInstalled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SetupState.installed()';
}


}




/// @nodoc


class SetupReady with DiagnosticableTreeMixin implements SetupState {
  const SetupReady();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SetupState.ready'))
    ;
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupReady);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SetupState.ready()';
}


}




// dart format on
