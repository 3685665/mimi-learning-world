import 'dart:async';
import 'dart:math' as math;

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../domain/models/app_settings.dart';
import '../../domain/models/item_lesson.dart';
import 'tone_synth.dart';
import 'wav_playback_source.dart';

/// Plays the app's sound effects and background music.
///
/// Every sound is synthesised on the device, so the app stays offline and adds
/// nothing to the download. Samples are rendered the first time they are heard
/// and then kept, and the long music loop is built on a background isolate so
/// starting music never stutters the screen.
class AudioHub {
  AudioHub._();

  static final AudioHub instance = AudioHub._();

  final _samples = <String, Uint8List>{};

  AudioPlayer? _sfx;
  AudioPlayer? _tapPlayer;
  int _tapEpoch = 0;
  AudioPlayer? _music;
  Uint8List? _loop;
  Future<Uint8List>? _loopJob;
  bool _musicOn = false;
  var _audioConfigured = false;
  Future<void>? _hubReady;

  bool get _inTest {
    return WidgetsBinding.instance.runtimeType.toString().contains('Test');
  }

  /// Tap uses its own player so it never stacks with other effects.
  Future<void> tap(AppSettings settings) async {
    if (!settings.soundEnabled || _inTest) {
      return;
    }
    final epoch = ++_tapEpoch;
    try {
      await _ensureHubReady();
      final bytes = _samples['tap'] ??= ToneSynth.tap();
      _tapPlayer ??= AudioPlayer();
      final player = _tapPlayer;
      if (player == null) {
        return;
      }
      await player.stop();
      if (epoch != _tapEpoch) {
        return;
      }
      await player.play(wavPlaybackSource(bytes, bucket: 'tap'));
    } catch (_) {}
  }

  /// Pre-render common taps so the first button press on a cold device is instant.
  void warmUp() {
    if (_inTest) {
      return;
    }
    _samples['tap'] ??= ToneSynth.tap();
    _samples['success'] ??= ToneSynth.success();
    _samples['celebrate'] ??= ToneSynth.celebrate();
    _samples['miss'] ??= ToneSynth.miss();
    _samples['sparkle'] ??= ToneSynth.sparkle();
    for (var i = 0; i < 3; i++) {
      final key = 'celebrate.$i';
      _samples[key] ??= switch (i) {
        0 => ToneSynth.celebrate(),
        1 => ToneSynth.celebrate2(),
        _ => ToneSynth.celebrate3(),
      };
    }
    _sfx ??= AudioPlayer();
    _tapPlayer ??= AudioPlayer();
    unawaited(_ensureHubReady());
  }

  Future<void> _ensureHubReady() {
    _hubReady ??= _startHub();
    return _hubReady!;
  }

  Future<void> _startHub() async {
    await _configurePlatformAudio();
    await _prepareSfxPlayer();
    await _prepareTapPlayer();
    await _warmWorldCues();
  }

  /// Android low-latency mode uses SoundPool, which does not report playback
  /// completion and struggles with longer WAV cues — use MediaPlayer for SFX.
  Future<void> _configurePlatformAudio() async {
    if (_inTest || kIsWeb || _audioConfigured) {
      return;
    }
    _audioConfigured = true;
    try {
      await AudioPlayer.global.setAudioContext(
        AudioContext(
          android: const AudioContextAndroid(
            contentType: AndroidContentType.sonification,
            usageType: AndroidUsageType.game,
            audioFocus: AndroidAudioFocus.gainTransientMayDuck,
          ),
          iOS: AudioContextIOS(
            category: AVAudioSessionCategory.playback,
            options: {
              AVAudioSessionOptions.mixWithOthers,
              AVAudioSessionOptions.duckOthers,
            },
          ),
        ),
      );
    } catch (_) {}
  }

  Future<void> _prepareSfxPlayer() async {
    final player = _sfx;
    if (player == null) {
      return;
    }
    try {
      if (!kIsWeb) {
        await player.setPlayerMode(PlayerMode.mediaPlayer);
      }
      await player.setReleaseMode(ReleaseMode.stop);
      await player.setVolume(0.7);
    } catch (_) {}
  }

  Future<void> _prepareTapPlayer() async {
    final player = _tapPlayer;
    if (player == null) {
      return;
    }
    try {
      if (!kIsWeb) {
        await player.setPlayerMode(PlayerMode.mediaPlayer);
      }
      await player.setReleaseMode(ReleaseMode.stop);
      await player.setVolume(0.78);
    } catch (_) {}
  }

  /// On web, [audioplayers_web] tears down the `<audio>` element on [stop]; any
  /// overlapping [play] can surface as an empty `src` MediaError.
  Future<void> _playWav(
    AudioPlayer player,
    String bucket,
    Uint8List bytes, {
    bool stopFirst = true,
    bool fireAndForget = false,
  }) async {
    Future<void> run() async {
      if (stopFirst) {
        await player.stop();
      }
      await player.play(wavPlaybackSource(bytes, bucket: bucket));
    }

    if (kIsWeb || !fireAndForget) {
      await run();
      return;
    }
    unawaited(run());
  }

  Future<void> _warmWorldCues() async {
    for (final cue in WorldCue.values) {
      final key = 'cue.${cue.name}';
      _samples[key] ??= _renderCue(cue);
    }
    _samples['colorSong'] ??= ToneSynth.colorSong();
    _samples['alphabetSong'] ??= ToneSynth.alphabetSong();
  }

  /// Cut off any sound still playing when the child leaves a screen.
  Future<void> stopAll() async {
    _tapEpoch++;
    try {
      await _sfx?.stop();
      await _tapPlayer?.stop();
    } catch (_) {}
  }

  Future<void> success(AppSettings settings) =>
      _playSfx(settings, 'success', ToneSynth.success);

  Future<void> miss(AppSettings settings) =>
      _playSfx(settings, 'miss', ToneSynth.miss);

  Future<void> celebrate(AppSettings settings) =>
      _playSfx(settings, 'celebrate', ToneSynth.celebrate);

  /// Picks one of three celebration jingles so wins never sound identical.
  Future<void> celebrateVaried(
    AppSettings settings, {
    bool awaitCompletion = false,
  }) {
    final pick = math.Random().nextInt(3);
    return _playSfx(
      settings,
      'celebrate.$pick',
      () => switch (pick) {
        0 => ToneSynth.celebrate(),
        1 => ToneSynth.celebrate2(),
        _ => ToneSynth.celebrate3(),
      },
      awaitCompletion: awaitCompletion,
    );
  }

  Future<void> sparkle(AppSettings settings) =>
      _playSfx(settings, 'sparkle', ToneSynth.sparkle);

  Future<void> colorSong(AppSettings settings) => _playSfx(
        settings,
        'colorSong',
        ToneSynth.colorSong,
        awaitCompletion: true,
      );

  Future<void> alphabetSong(AppSettings settings) => _playSfx(
        settings,
        'alphabetSong',
        ToneSynth.alphabetSong,
        awaitCompletion: true,
      );

  Future<void> worldCue(AppSettings settings, WorldCue cue) {
    return _playSfx(
      settings,
      'cue.${cue.name}',
      () => _renderCue(cue),
      awaitCompletion: true,
    );
  }

  static Uint8List _renderCue(WorldCue cue) {
    return switch (cue) {
      WorldCue.roar => ToneSynth.cueRoar(),
      WorldCue.meow => ToneSynth.cueMeow(),
      WorldCue.bark => ToneSynth.cueBark(),
      WorldCue.chirp => ToneSynth.cueChirp(),
      WorldCue.splash => ToneSynth.cueSplash(),
      WorldCue.rumble => ToneSynth.cueRumble(),
      WorldCue.honk => ToneSynth.cueHonk(),
      WorldCue.siren => ToneSynth.cueSiren(),
      WorldCue.rain => ToneSynth.cueRain(),
      WorldCue.wind => ToneSynth.cueWind(),
      WorldCue.thunder => ToneSynth.cueThunder(),
      WorldCue.chime => ToneSynth.cueChime(),
      WorldCue.nibble => ToneSynth.cueNibble(),
      WorldCue.pop => ToneSynth.cuePop(),
      WorldCue.drum => ToneSynth.cueDrum(),
      WorldCue.buzz => ToneSynth.cueBuzz(),
      WorldCue.hoot => ToneSynth.cueHoot(),
      WorldCue.moo => ToneSynth.cueMoo(),
      WorldCue.neigh => ToneSynth.cueNeigh(),
    };
  }

  Future<void> syncMusic(AppSettings settings) async {
    if (_inTest) {
      return;
    }
    try {
      if (!settings.musicEnabled) {
        _musicOn = false;
        await _music?.stop();
        return;
      }
      if (_musicOn) {
        return;
      }

      final loop = _loop ??= await (_loopJob ??= compute(_renderMusicLoop, 0));
      _music ??= AudioPlayer();
      final player = _music;
      if (player == null) {
        return;
      }

      // Re-check: the parent may have switched music off while the loop was
      // still rendering.
      if (!settings.musicEnabled || _musicOn) {
        return;
      }
      await player.setReleaseMode(ReleaseMode.loop);
      await player.setVolume(0.14);
      await _playWav(player, 'music', loop, stopFirst: false);
      _musicOn = true;
    } catch (_) {}
  }

  Future<void> pauseMusic() async {
    _musicOn = false;
    try {
      await _music?.pause();
    } catch (_) {}
  }

  Future<void> _playSfx(
    AppSettings settings,
    String key,
    Uint8List Function() build, {
    bool immediate = false,
    bool awaitCompletion = false,
  }) async {
    if (!settings.soundEnabled || _inTest) {
      return;
    }
    try {
      await _ensureHubReady();
      final bytes = _samples[key] ??= build();
      _sfx ??= AudioPlayer();
      final player = _sfx;
      if (player == null) {
        return;
      }
      if (immediate) {
        // Do not stop the current note: tap must feel instant even mid-speech.
        await _playWav(
          player,
          'sfx',
          bytes,
          stopFirst: false,
          fireAndForget: !kIsWeb,
        );
        return;
      }
      if (awaitCompletion) {
        await _playWav(player, 'sfx', bytes);
        final clip = ToneSynth.wavDuration(bytes);
        final wait = clip == Duration.zero
            ? const Duration(milliseconds: 400)
            : clip + const Duration(milliseconds: 60);
        await Future.any([
          player.onPlayerComplete.first,
          Future<void>.delayed(wait),
        ]);
        return;
      }
      // Stop the previous note but do not wait for playback to finish (native).
      await _playWav(
        player,
        'sfx',
        bytes,
        fireAndForget: !kIsWeb,
      );
    } catch (_) {}
  }
}

/// Rendered off the main isolate: the loop is a few hundred thousand samples.
Uint8List _renderMusicLoop(int _) => ToneSynth.musicLoop();

class MusicBed extends StatefulWidget {
  const MusicBed({super.key, required this.settings, required this.child});

  final AppSettings settings;
  final Widget child;

  @override
  State<MusicBed> createState() => _MusicBedState();
}

class _MusicBedState extends State<MusicBed> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    AudioHub.instance.syncMusic(widget.settings);
  }

  @override
  void didUpdateWidget(covariant MusicBed oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.settings.musicEnabled != widget.settings.musicEnabled) {
      AudioHub.instance.syncMusic(widget.settings);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      AudioHub.instance.pauseMusic();
    } else if (state == AppLifecycleState.resumed) {
      AudioHub.instance.syncMusic(widget.settings);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
