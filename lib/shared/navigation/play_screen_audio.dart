import 'package:flutter/widgets.dart';

import '../services/audio_service.dart';
import '../services/voice_service.dart';

/// Keeps speech and lesson sounds tied to the screen the child is on.
abstract final class PlayScreenAudio {
  static var _epoch = 0;

  /// Generation of the screen that may speak. Older [capture] values are ignored.
  static int capture() => _epoch;

  static bool alive(int ticket) => ticket == _epoch;

  /// New route took over: cut everything and drop speech from screens below.
  static void handoff() {
    _epoch++;
    _silenceAll();
  }

  /// A new utterance on the same screen replaces the last one (voice only).
  static void supersedeSpeech() {
    _epoch++;
    VoiceHub.instance.stop();
  }

  static void stop() => handoff();

  static void _silenceAll() {
    VoiceHub.instance.stop();
    AudioHub.instance.stopAll();
  }

  static void popHome(BuildContext context) {
    stop();
    Navigator.of(context).pop();
  }
}

/// Runs [PlayScreenAudio.handoff] once when a play route opens.
///
/// Do not call handoff from [PageRouteBuilder.pageBuilder]: that builder can
/// run on every transition frame and would cancel speech the child just started.
class PlayRouteShell extends StatefulWidget {
  const PlayRouteShell({super.key, required this.child});

  final Widget child;

  @override
  State<PlayRouteShell> createState() => _PlayRouteShellState();
}

class _PlayRouteShellState extends State<PlayRouteShell> {
  @override
  void initState() {
    super.initState();
    PlayScreenAudio.handoff();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
