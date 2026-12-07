import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../domain/models/app_settings.dart';
import '../../shared/services/voice_service.dart';
import '../storage/settings_storage.dart';

class SettingsController extends ChangeNotifier {
  SettingsController({
    required this.storage,
    AppSettings initial = const AppSettings(),
  }) : _settings = initial {
    VoiceHub.instance.setPreferredVoices(initial.preferredVoices);
  }

  final SettingsStorage storage;
  AppSettings _settings;

  AppSettings get settings => _settings;

  Future<void> update(AppSettings next) async {
    final localeChanged = next.localeCode != _settings.localeCode;
    final voicesChanged = !mapEquals(next.preferredVoices, _settings.preferredVoices);
    await storage.save(next);
    _settings = next;
    VoiceHub.instance.setPreferredVoices(next.preferredVoices);
    if (next.soundEnabled && (localeChanged || voicesChanged)) {
      unawaited(VoiceHub.instance.warmUp(next.localeCode));
    }
    notifyListeners();
  }

  Future<void> reset() async {
    _settings = await storage.reset();
    notifyListeners();
  }
}
