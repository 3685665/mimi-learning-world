import 'package:flutter/material.dart';

import 'progress_controller.dart';

class ProgressScope extends InheritedNotifier<ProgressController> {
  const ProgressScope({
    required ProgressController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static ProgressController? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ProgressScope>()?.notifier;
  }

  static ProgressController of(BuildContext context) {
    final controller = maybeOf(context);
    if (controller == null) {
      throw StateError('ProgressScope is missing from the widget tree.');
    }
    return controller;
  }
}
