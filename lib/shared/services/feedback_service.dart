import 'package:flutter/services.dart';

import '../../domain/models/app_settings.dart';
import 'audio_service.dart';

class FeedbackService {
  const FeedbackService(this.settings);

  final AppSettings settings;

  Future<void> success() async {
    if (!settings.hapticsEnabled) {
      return;
    }
    await HapticFeedback.lightImpact();
  }

  Future<void> gentleMiss() async {
    await AudioHub.instance.miss(settings);
    if (!settings.hapticsEnabled) {
      return;
    }
    await HapticFeedback.selectionClick();
  }

  Future<void> playSuccessSound() async {
    await AudioHub.instance.success(settings);
  }

  Future<void> playCelebrateSound() async {
    await AudioHub.instance.celebrateVaried(settings);
  }

  Future<void> tap() async {
    await AudioHub.instance.tap(settings);
  }

  /// Instant press feedback: haptic first, sound without waiting.
  void tapNow() {
    if (settings.hapticsEnabled) {
      HapticFeedback.lightImpact();
    }
    AudioHub.instance.tap(settings);
  }
}
