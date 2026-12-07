import 'dart:convert';

import 'difficulty.dart';

enum VisualEffectsIntensity { low, medium, high }

enum TextSizeOption { small, medium, large }

class AppSettings {
  const AppSettings({
    this.localeCode = 'en',
    this.soundEnabled = true,
    this.musicEnabled = false,
    this.animationEnabled = true,
    this.reducedMotion = false,
    this.hapticsEnabled = true,
    this.visualEffects = VisualEffectsIntensity.medium,
    this.difficulty = DifficultyLevel.easy,
    this.hintsEnabled = true,
    this.textSize = TextSizeOption.medium,
    this.guidedWorlds = false,
    this.preferredVoices = const {},
  });

  final String localeCode;
  final bool soundEnabled;
  final bool musicEnabled;
  final bool animationEnabled;
  final bool reducedMotion;
  final bool hapticsEnabled;
  final VisualEffectsIntensity visualEffects;
  final DifficultyLevel difficulty;
  final bool hintsEnabled;
  final TextSizeOption textSize;
  final bool guidedWorlds;

  /// The voice a parent picked for a language, keyed by base language code
  /// (`tr`, `zh`…). Languages missing from the map use the automatic choice.
  final Map<String, String> preferredVoices;

  /// The parent's voice for [languageCode], or null for the automatic pick.
  String? preferredVoiceFor(String languageCode) =>
      preferredVoices[languageCode.split('-').first.toLowerCase()];

  /// Returns a copy with the voice for one language set or, with null, back on
  /// automatic.
  AppSettings withPreferredVoice(String languageCode, String? voiceName) {
    final key = languageCode.split('-').first.toLowerCase();
    final next = Map<String, String>.of(preferredVoices);
    if (voiceName == null || voiceName.isEmpty) {
      next.remove(key);
    } else {
      next[key] = voiceName;
    }
    return copyWith(preferredVoices: next);
  }

  double get textScale => switch (textSize) {
    TextSizeOption.small => 0.96,
    TextSizeOption.medium => 1.06,
    TextSizeOption.large => 1.22,
  };

  AppSettings copyWith({
    String? localeCode,
    bool? soundEnabled,
    bool? musicEnabled,
    bool? animationEnabled,
    bool? reducedMotion,
    bool? hapticsEnabled,
    VisualEffectsIntensity? visualEffects,
    DifficultyLevel? difficulty,
    bool? hintsEnabled,
    TextSizeOption? textSize,
    bool? guidedWorlds,
    Map<String, String>? preferredVoices,
  }) {
    return AppSettings(
      localeCode: localeCode ?? this.localeCode,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      musicEnabled: musicEnabled ?? this.musicEnabled,
      animationEnabled: animationEnabled ?? this.animationEnabled,
      reducedMotion: reducedMotion ?? this.reducedMotion,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      visualEffects: visualEffects ?? this.visualEffects,
      difficulty: difficulty ?? this.difficulty,
      hintsEnabled: hintsEnabled ?? this.hintsEnabled,
      textSize: textSize ?? this.textSize,
      guidedWorlds: guidedWorlds ?? this.guidedWorlds,
      preferredVoices: preferredVoices ?? this.preferredVoices,
    );
  }

  Map<String, Object> toMap() {
    return {
      'localeCode': localeCode,
      'soundEnabled': soundEnabled,
      'musicEnabled': musicEnabled,
      'animationEnabled': animationEnabled,
      'reducedMotion': reducedMotion,
      'hapticsEnabled': hapticsEnabled,
      'visualEffects': visualEffects.name,
      'difficulty': difficulty.name,
      'hintsEnabled': hintsEnabled,
      'textSize': textSize.name,
      'guidedWorlds': guidedWorlds,
      // Stored as one JSON string so it fits the flat key/value preferences.
      'preferredVoices': jsonEncode(preferredVoices),
    };
  }

  static Map<String, String> _decodeVoices(Object? raw) {
    if (raw is Map) {
      return {
        for (final entry in raw.entries)
          if (entry.value is String && (entry.value as String).isNotEmpty)
            entry.key.toString(): entry.value as String,
      };
    }
    if (raw is String && raw.isNotEmpty) {
      try {
        return _decodeVoices(jsonDecode(raw));
      } catch (_) {
        return const {};
      }
    }
    return const {};
  }

  factory AppSettings.fromMap(Map<String, Object?> map) {
    return AppSettings(
      localeCode: map['localeCode'] as String? ?? 'en',
      soundEnabled: map['soundEnabled'] as bool? ?? true,
      musicEnabled: map['musicEnabled'] as bool? ?? false,
      animationEnabled: map['animationEnabled'] as bool? ?? true,
      reducedMotion: map['reducedMotion'] as bool? ?? false,
      hapticsEnabled: map['hapticsEnabled'] as bool? ?? true,
      visualEffects: VisualEffectsIntensity.values.firstWhere(
        (value) => value.name == map['visualEffects'],
        orElse: () => VisualEffectsIntensity.medium,
      ),
      difficulty: DifficultyLevel.values.firstWhere(
        (value) => value.name == map['difficulty'],
        orElse: () => DifficultyLevel.easy,
      ),
      hintsEnabled: map['hintsEnabled'] as bool? ?? true,
      textSize: TextSizeOption.values.firstWhere(
        (value) => value.name == map['textSize'],
        orElse: () => TextSizeOption.medium,
      ),
      guidedWorlds: map['guidedWorlds'] as bool? ?? false,
      preferredVoices: _decodeVoices(map['preferredVoices']),
    );
  }
}
