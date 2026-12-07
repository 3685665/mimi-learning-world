import 'package:flutter/material.dart';

import '../../core/theme/app_motion.dart';
import '../../domain/models/mimi_mood.dart';
import 'home_atmosphere.dart';
import 'mimi_bunny.dart';

/// Mimi standing beside a menu with a short line in a speech cloud.
///
/// She is the only character in the app, so wherever a child sees her they
/// know the words in the cloud are the instructions. Tapping her repeats them.
class MimiGreeter extends StatelessWidget {
  const MimiGreeter({
    super.key,
    required this.motion,
    required this.speech,
    required this.size,
    this.cloudWidth = 200,
    this.mood = MimiMood.happy,
    this.onTap,
    this.maxLines = 3,
  });

  final AppMotion motion;
  final String speech;

  /// Mimi's drawn height.
  final double size;
  final double cloudWidth;
  final MimiMood mood;
  final VoidCallback? onTap;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final body = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SweetBob(
          motion: motion,
          amplitude: 3,
          wobble: 0.01,
          child: MimiBunny(mood: mood, motion: motion, size: size),
        ),
        if (speech.isNotEmpty)
          SpeechCloud(
            text: speech,
            maxLines: maxLines,
            maxWidth: cloudWidth,
            tail: CloudTail.up,
            textAlign: TextAlign.center,
          ),
      ],
    );
    if (onTap == null) {
      return body;
    }
    return Semantics(
      button: true,
      label: speech,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: body,
      ),
    );
  }
}
