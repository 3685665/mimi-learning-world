import 'package:flutter/material.dart';

import 'purchase_controller.dart';

class PurchaseScope extends InheritedNotifier<PurchaseController> {
  const PurchaseScope({
    required PurchaseController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static PurchaseController? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<PurchaseScope>()
        ?.notifier;
  }

  static PurchaseController of(BuildContext context) {
    final controller = maybeOf(context);
    if (controller == null) {
      throw StateError('PurchaseScope is missing from the widget tree.');
    }
    return controller;
  }

  /// True when everything is unlocked, treating a missing scope as unlocked so
  /// widget tests and previews are never blocked by a paywall.
  static bool isUnlocked(BuildContext context) {
    return maybeOf(context)?.unlocked ?? true;
  }
}
