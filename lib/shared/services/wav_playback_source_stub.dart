import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';

Source wavPlaybackSource(Uint8List bytes, {String bucket = 'default'}) {
  return BytesSource(bytes, mimeType: 'audio/wav');
}