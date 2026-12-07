import 'dart:js_interop';
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:web/web.dart' as web;

final _blobByBucket = <String, String>{};

/// Blob URLs avoid large `data:` URI limits and races inside the web plugin.
Source wavPlaybackSource(Uint8List bytes, {String bucket = 'default'}) {
  final previous = _blobByBucket[bucket];
  if (previous != null) {
    web.URL.revokeObjectURL(previous);
    _blobByBucket.remove(bucket);
  }

  final blob = web.Blob(
    <JSUint8Array>[bytes.toJS].toJS,
    web.BlobPropertyBag(type: 'audio/wav'),
  );
  final url = web.URL.createObjectURL(blob);
  _blobByBucket[bucket] = url;
  return UrlSource(url);
}