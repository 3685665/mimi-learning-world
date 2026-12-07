import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/theme/app_motion.dart';
import '../../domain/models/app_settings.dart';
import '../navigation/play_screen_audio.dart';
import '../widgets/celebration_screen_fx.dart';
import 'audio_service.dart';
import 'feedback_service.dart';
import 'learn_voice.dart';

Future<void> _celebrationAudioThenSpeech(
  AppSettings settings,
  String localeCode,
  String praise,
) async {
  await AudioHub.instance.celebrateVaried(
    settings,
    awaitCompletion: true,
  );
  await LearnVoice.sayText(
    settings: settings,
    localeCode: localeCode,
    text: praise,
  );
}

/// Shared win moment: a quick cheer, a short praise line, then on.
abstract final class VictoryFlow {
  static const _pause = Duration(milliseconds: 420);
  static const _finalPause = Duration(milliseconds: 580);

  static const _cheerKeys = [
    'victoryCheer01',
    'victoryCheer02',
    'victoryCheer03',
    'victoryCheer04',
    'victoryCheer05',
    'victoryCheer06',
    'victoryCheer07',
    'victoryCheer08',
    'victoryCheer09',
    'victoryCheer10',
    'victoryCheer11',
    'victoryCheer12',
    'victoryCheer13',
    'victoryCheer14',
    'victoryCheer15',
    'victoryCheer16',
    'victoryCheer17',
    'victoryCheer18',
    'victoryCheer19',
    'victoryCheer20',
  ];

  static String praiseLine(BuildContext context) {
    return LearnCopy.of(
      context,
      _cheerKeys[math.Random().nextInt(_cheerKeys.length)],
    );
  }

  static String? subtitleLine(BuildContext context, {required bool finalRound}) {
    return LearnCopy.of(
      context,
      finalRound ? 'victoryFinalSub' : 'victoryRoundSub',
    );
  }

  /// Praise and cheer without advancing — the caller decides when to move on.
  static Future<void> celebrate({
    required BuildContext context,
    String? praiseText,
    bool finalRound = false,
    Duration? holdDuration,
    AppMotion? motion,
  }) async {
    final settings = SettingsScope.of(context).settings;
    final praise = praiseText ?? praiseLine(context);
    final pause = holdDuration ?? (finalRound ? _finalPause : _pause);
    final fxMotion = motion ?? AppMotion.fromSettings(settings);
    final fx = CelebrationScreenFx.run(
      context,
      motion: fxMotion,
      intense: finalRound,
      message: praise,
    );
    unawaited(FeedbackService(settings).success());
    PlayScreenAudio.supersedeSpeech();
    await _celebrationAudioThenSpeech(
      settings,
      settings.localeCode,
      praise,
    );
    if (pause > Duration.zero) {
      await Future<void>.delayed(pause);
    }
    await fx;
  }

  static Future<void> celebrateAndContinue({
    required BuildContext context,
    required Future<void> Function() onContinue,
    String? praiseText,
    bool finalRound = false,
    Duration? holdDuration,
    AppMotion? motion,
  }) async {
    final settings = SettingsScope.of(context).settings;
    final praise = praiseText ?? praiseLine(context);
    final pause = holdDuration ?? (finalRound ? _finalPause : _pause);
    final fxMotion = motion ?? AppMotion.fromSettings(settings);
    unawaited(
      CelebrationScreenFx.run(
        context,
        motion: fxMotion,
        intense: finalRound,
        message: praise,
      ),
    );
    unawaited(FeedbackService(settings).success());
    PlayScreenAudio.supersedeSpeech();
    await _celebrationAudioThenSpeech(
      settings,
      settings.localeCode,
      praise,
    );
    CelebrationScreenFx.dismissActive();
    if (finalRound && pause > Duration.zero) {
      await Future<void>.delayed(pause);
    }
    if (context.mounted) {
      await onContinue();
    }
  }
}
