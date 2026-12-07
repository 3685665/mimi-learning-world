import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';

import 'wav_playback_source_stub.dart'
    if (dart.library.js_interop) 'wav_playback_source_web.dart' as impl;

/// Builds a platform [Source] for in-memory PCM WAV bytes.
///
/// On web, [bucket] groups blob URLs so the previous object URL for that player
/// can be revoked before assigning a new one.
Source wavPlaybackSource(Uint8List bytes, {String bucket = 'default'}) {
  return impl.wavPlaybackSource(bytes, bucket: bucket);
}