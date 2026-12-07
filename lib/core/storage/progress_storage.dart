import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/play_progress.dart';

class ProgressStorage {
  static const _key = 'mysweetworld.progress.v1';

  Future<PlayProgress> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key);
      if (raw == null || raw.isEmpty) {
        return const PlayProgress();
      }
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return PlayProgress.fromMap(decoded);
      }
      if (decoded is Map) {
        return PlayProgress.fromMap(
          decoded.map((key, value) => MapEntry('$key', value)),
        );
      }
      return const PlayProgress();
    } catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'progress_storage',
          context: ErrorDescription('while loading play progress'),
        ),
      );
      return const PlayProgress();
    }
  }

  Future<void> save(PlayProgress progress) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, jsonEncode(progress.toMap()));
    } catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stack,
          library: 'progress_storage',
          context: ErrorDescription('while saving play progress'),
        ),
      );
    }
  }
}
