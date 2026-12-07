import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/app_settings.dart';

class SettingsStorage {
  static const _prefix = 'mysweetworld.settings.';

  Future<AppSettings> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      return AppSettings.fromMap({
        'localeCode': prefs.getString('${_prefix}localeCode'),
        'soundEnabled': prefs.getBool('${_prefix}soundEnabled'),
        'musicEnabled': prefs.getBool('${_prefix}musicEnabled'),
        'animationEnabled': prefs.getBool('${_prefix}animationEnabled'),
        'reducedMotion': prefs.getBool('${_prefix}reducedMotion'),
        'hapticsEnabled': prefs.getBool('${_prefix}hapticsEnabled'),
        'visualEffects': prefs.getString('${_prefix}visualEffects'),
        'difficulty': prefs.getString('${_prefix}difficulty'),
        'hintsEnabled': prefs.getBool('${_prefix}hintsEnabled'),
        'textSize': prefs.getString('${_prefix}textSize'),
        'guidedWorlds': prefs.getBool('${_prefix}guidedWorlds'),
        'preferredVoices': prefs.getString('${_prefix}preferredVoices'),
      });
    } catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'settings_storage',
          context: ErrorDescription('while loading caregiver settings'),
        ),
      );
      return const AppSettings();
    }
  }

  Future<void> save(AppSettings settings) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final map = settings.toMap();
      for (final entry in map.entries) {
        final key = '$_prefix${entry.key}';
        final value = entry.value;
        if (value is bool) {
          await prefs.setBool(key, value);
        } else if (value is String) {
          await prefs.setString(key, value);
        }
      }
      await prefs.reload();
    } catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'settings_storage',
          context: ErrorDescription('while saving caregiver settings'),
        ),
      );
      rethrow;
    }
  }

  Future<AppSettings> reset() async {
    const defaults = AppSettings();
    await save(defaults);
    return defaults;
  }
}
