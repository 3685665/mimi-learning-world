import 'package:freezed_annotation/freezed_annotation.dart';

part 'sensory_settings.freezed.dart';

@freezed
abstract class SensoryPreferences with _$SensoryPreferences {
  const factory SensoryPreferences({
    @Default(true) bool soundEnabled,
    @Default(true) bool voiceEnabled,
    @Default(false) bool musicEnabled,
    @Default(false) bool reducedMotion,
    @Default(false) bool hapticEnabled,
    @Default('low') String animationIntensity,
  }) = _SensoryPreferences;
}