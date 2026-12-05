// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sensory_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SensoryPreferences {

 bool get soundEnabled; bool get voiceEnabled; bool get musicEnabled; bool get reducedMotion; bool get hapticEnabled; String get animationIntensity;
/// Create a copy of SensoryPreferences
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SensoryPreferencesCopyWith<SensoryPreferences> get copyWith => _$SensoryPreferencesCopyWithImpl<SensoryPreferences>(this as SensoryPreferences, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SensoryPreferences&&(identical(other.soundEnabled, soundEnabled) || other.soundEnabled == soundEnabled)&&(identical(other.voiceEnabled, voiceEnabled) || other.voiceEnabled == voiceEnabled)&&(identical(other.musicEnabled, musicEnabled) || other.musicEnabled == musicEnabled)&&(identical(other.reducedMotion, reducedMotion) || other.reducedMotion == reducedMotion)&&(identical(other.hapticEnabled, hapticEnabled) || other.hapticEnabled == hapticEnabled)&&(identical(other.animationIntensity, animationIntensity) || other.animationIntensity == animationIntensity));
}


@override
int get hashCode => Object.hash(runtimeType,soundEnabled,voiceEnabled,musicEnabled,reducedMotion,hapticEnabled,animationIntensity);

@override
String toString() {
  return 'SensoryPreferences(soundEnabled: $soundEnabled, voiceEnabled: $voiceEnabled, musicEnabled: $musicEnabled, reducedMotion: $reducedMotion, hapticEnabled: $hapticEnabled, animationIntensity: $animationIntensity)';
}


}

/// @nodoc
abstract mixin class $SensoryPreferencesCopyWith<$Res>  {
  factory $SensoryPreferencesCopyWith(SensoryPreferences value, $Res Function(SensoryPreferences) _then) = _$SensoryPreferencesCopyWithImpl;
@useResult
$Res call({
 bool soundEnabled, bool voiceEnabled, bool musicEnabled, bool reducedMotion, bool hapticEnabled, String animationIntensity
});




}
/// @nodoc
class _$SensoryPreferencesCopyWithImpl<$Res>
    implements $SensoryPreferencesCopyWith<$Res> {
  _$SensoryPreferencesCopyWithImpl(this._self, this._then);

  final SensoryPreferences _self;
  final $Res Function(SensoryPreferences) _then;

/// Create a copy of SensoryPreferences
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? soundEnabled = null,Object? voiceEnabled = null,Object? musicEnabled = null,Object? reducedMotion = null,Object? hapticEnabled = null,Object? animationIntensity = null,}) {
  return _then(_self.copyWith(
soundEnabled: null == soundEnabled ? _self.soundEnabled : soundEnabled // ignore: cast_nullable_to_non_nullable
as bool,voiceEnabled: null == voiceEnabled ? _self.voiceEnabled : voiceEnabled // ignore: cast_nullable_to_non_nullable
as bool,musicEnabled: null == musicEnabled ? _self.musicEnabled : musicEnabled // ignore: cast_nullable_to_non_nullable
as bool,reducedMotion: null == reducedMotion ? _self.reducedMotion : reducedMotion // ignore: cast_nullable_to_non_nullable
as bool,hapticEnabled: null == hapticEnabled ? _self.hapticEnabled : hapticEnabled // ignore: cast_nullable_to_non_nullable
as bool,animationIntensity: null == animationIntensity ? _self.animationIntensity : animationIntensity // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SensoryPreferences].
extension SensoryPreferencesPatterns on SensoryPreferences {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SensoryPreferences value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SensoryPreferences() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SensoryPreferences value)  $default,){
final _that = this;
switch (_that) {
case _SensoryPreferences():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SensoryPreferences value)?  $default,){
final _that = this;
switch (_that) {
case _SensoryPreferences() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool soundEnabled,  bool voiceEnabled,  bool musicEnabled,  bool reducedMotion,  bool hapticEnabled,  String animationIntensity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SensoryPreferences() when $default != null:
return $default(_that.soundEnabled,_that.voiceEnabled,_that.musicEnabled,_that.reducedMotion,_that.hapticEnabled,_that.animationIntensity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool soundEnabled,  bool voiceEnabled,  bool musicEnabled,  bool reducedMotion,  bool hapticEnabled,  String animationIntensity)  $default,) {final _that = this;
switch (_that) {
case _SensoryPreferences():
return $default(_that.soundEnabled,_that.voiceEnabled,_that.musicEnabled,_that.reducedMotion,_that.hapticEnabled,_that.animationIntensity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool soundEnabled,  bool voiceEnabled,  bool musicEnabled,  bool reducedMotion,  bool hapticEnabled,  String animationIntensity)?  $default,) {final _that = this;
switch (_that) {
case _SensoryPreferences() when $default != null:
return $default(_that.soundEnabled,_that.voiceEnabled,_that.musicEnabled,_that.reducedMotion,_that.hapticEnabled,_that.animationIntensity);case _:
  return null;

}
}

}

/// @nodoc


class _SensoryPreferences implements SensoryPreferences {
  const _SensoryPreferences({this.soundEnabled = true, this.voiceEnabled = true, this.musicEnabled = false, this.reducedMotion = false, this.hapticEnabled = false, this.animationIntensity = 'low'});
  

@override@JsonKey() final  bool soundEnabled;
@override@JsonKey() final  bool voiceEnabled;
@override@JsonKey() final  bool musicEnabled;
@override@JsonKey() final  bool reducedMotion;
@override@JsonKey() final  bool hapticEnabled;
@override@JsonKey() final  String animationIntensity;

/// Create a copy of SensoryPreferences
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SensoryPreferencesCopyWith<_SensoryPreferences> get copyWith => __$SensoryPreferencesCopyWithImpl<_SensoryPreferences>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SensoryPreferences&&(identical(other.soundEnabled, soundEnabled) || other.soundEnabled == soundEnabled)&&(identical(other.voiceEnabled, voiceEnabled) || other.voiceEnabled == voiceEnabled)&&(identical(other.musicEnabled, musicEnabled) || other.musicEnabled == musicEnabled)&&(identical(other.reducedMotion, reducedMotion) || other.reducedMotion == reducedMotion)&&(identical(other.hapticEnabled, hapticEnabled) || other.hapticEnabled == hapticEnabled)&&(identical(other.animationIntensity, animationIntensity) || other.animationIntensity == animationIntensity));
}


@override
int get hashCode => Object.hash(runtimeType,soundEnabled,voiceEnabled,musicEnabled,reducedMotion,hapticEnabled,animationIntensity);

@override
String toString() {
  return 'SensoryPreferences(soundEnabled: $soundEnabled, voiceEnabled: $voiceEnabled, musicEnabled: $musicEnabled, reducedMotion: $reducedMotion, hapticEnabled: $hapticEnabled, animationIntensity: $animationIntensity)';
}


}

/// @nodoc
abstract mixin class _$SensoryPreferencesCopyWith<$Res> implements $SensoryPreferencesCopyWith<$Res> {
  factory _$SensoryPreferencesCopyWith(_SensoryPreferences value, $Res Function(_SensoryPreferences) _then) = __$SensoryPreferencesCopyWithImpl;
@override @useResult
$Res call({
 bool soundEnabled, bool voiceEnabled, bool musicEnabled, bool reducedMotion, bool hapticEnabled, String animationIntensity
});




}
/// @nodoc
class __$SensoryPreferencesCopyWithImpl<$Res>
    implements _$SensoryPreferencesCopyWith<$Res> {
  __$SensoryPreferencesCopyWithImpl(this._self, this._then);

  final _SensoryPreferences _self;
  final $Res Function(_SensoryPreferences) _then;

/// Create a copy of SensoryPreferences
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? soundEnabled = null,Object? voiceEnabled = null,Object? musicEnabled = null,Object? reducedMotion = null,Object? hapticEnabled = null,Object? animationIntensity = null,}) {
  return _then(_SensoryPreferences(
soundEnabled: null == soundEnabled ? _self.soundEnabled : soundEnabled // ignore: cast_nullable_to_non_nullable
as bool,voiceEnabled: null == voiceEnabled ? _self.voiceEnabled : voiceEnabled // ignore: cast_nullable_to_non_nullable
as bool,musicEnabled: null == musicEnabled ? _self.musicEnabled : musicEnabled // ignore: cast_nullable_to_non_nullable
as bool,reducedMotion: null == reducedMotion ? _self.reducedMotion : reducedMotion // ignore: cast_nullable_to_non_nullable
as bool,hapticEnabled: null == hapticEnabled ? _self.hapticEnabled : hapticEnabled // ignore: cast_nullable_to_non_nullable
as bool,animationIntensity: null == animationIntensity ? _self.animationIntensity : animationIntensity // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
