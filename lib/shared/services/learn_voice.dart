import '../../data/catalogs/item_lessons.dart';
import '../../domain/models/app_settings.dart';
import '../navigation/play_screen_audio.dart';
import 'audio_service.dart';
import 'voice_service.dart';

abstract final class LearnVoice {
  /// Every utterance passes through here, so this is where the parent's voice
  /// choice reaches the engine without each screen having to remember to.
  static Future<void> _say(
    String text, {
    required AppSettings settings,
    required String localeCode,
    required int ticket,
  }) async {
    if (!PlayScreenAudio.alive(ticket)) {
      return;
    }
    VoiceHub.instance.setPreferredVoices(settings.preferredVoices);
    await VoiceHub.instance.speak(
      text,
      localeCode: localeCode,
      enabled: settings.soundEnabled,
    );
  }

  /// Gets the engine and the current language's voice ready before the child
  /// taps anything.
  static Future<void> warmUp(AppSettings settings) {
    if (!settings.soundEnabled) {
      return Future.value();
    }
    VoiceHub.instance.setPreferredVoices(settings.preferredVoices);
    return VoiceHub.instance.warmUp(settings.localeCode);
  }

  static Future<void> sayName({
    required AppSettings settings,
    required String localeCode,
    required String itemId,
    required String name,
    void Function()? onAfterCue,
  }) async {
    PlayScreenAudio.supersedeSpeech();
    final ticket = PlayScreenAudio.capture();
    final lesson = ItemLessons.byId(itemId);
    if (!PlayScreenAudio.alive(ticket)) {
      return;
    }
    await AudioHub.instance.worldCue(settings, lesson.cue);
    if (!PlayScreenAudio.alive(ticket)) {
      return;
    }
    onAfterCue?.call();
    if (!PlayScreenAudio.alive(ticket)) {
      return;
    }
    await _say(
      name,
      settings: settings,
      localeCode: localeCode,
      ticket: ticket,
    );
  }

  static Future<void> sayLesson({
    required AppSettings settings,
    required String localeCode,
    required String itemId,
    required String name,
  }) async {
    PlayScreenAudio.supersedeSpeech();
    final ticket = PlayScreenAudio.capture();
    final lesson = ItemLessons.byId(itemId);
    if (!PlayScreenAudio.alive(ticket)) {
      return;
    }
    await AudioHub.instance.worldCue(settings, lesson.cue);
    if (!PlayScreenAudio.alive(ticket)) {
      return;
    }
    await _say(
      name,
      settings: settings,
      localeCode: localeCode,
      ticket: ticket,
    );
    if (!PlayScreenAudio.alive(ticket)) {
      return;
    }
    if (itemId.startsWith('color')) {
      await AudioHub.instance.colorSong(settings);
    } else if (itemId.startsWith('letter')) {
      await AudioHub.instance.alphabetSong(settings);
    }
  }

  static Future<void> sayText({
    required AppSettings settings,
    required String localeCode,
    required String text,
  }) {
    PlayScreenAudio.supersedeSpeech();
    final ticket = PlayScreenAudio.capture();
    return _say(
      text,
      settings: settings,
      localeCode: localeCode,
      ticket: ticket,
    );
  }
}
