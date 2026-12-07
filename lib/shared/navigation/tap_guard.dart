import 'dart:async';

import 'package:flutter/widgets.dart';

/// App-wide lock for routes that must never stack (paywall, caregiver flow).
///
/// Unlike [TapGuard], this survives across screens so a burst of taps on
/// "Unlock" cannot queue several paywalls that pop open one after another.
class NavLock {
  NavLock._();

  static var _busy = false;

  static Future<R?> guard<R>(Future<R?> Function() action) async {
    if (_busy) {
      return null;
    }
    _busy = true;
    try {
      return await action();
    } finally {
      _busy = false;
    }
  }
}

/// Blocks a second navigation while the first push is still in flight.
///
/// Small children tap again when nothing seems to happen, which stacks the
/// same screen several times deep. Each screen keeps its own guard so a slow
/// world map does not freeze the home buttons forever.
mixin TapGuard<T extends StatefulWidget> on State<T> {
  bool _navBusy = false;

  Future<R?> guardNav<R>(Future<R?> Function() navigate) async {
    if (_navBusy) {
      return null;
    }
    _navBusy = true;
    try {
      return await navigate();
    } finally {
      if (mounted) {
        _navBusy = false;
      } else {
        _navBusy = false;
      }
    }
  }

  /// Fire-and-forget helper for sounds that must not block navigation.
  void fireAndForget(Future<void> future) {
    unawaited(future.catchError((_) {}));
  }
}
