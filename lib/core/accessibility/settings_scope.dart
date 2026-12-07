import 'package:flutter/material.dart';

import 'settings_controller.dart';

class SettingsScope extends InheritedNotifier<SettingsController> {
  const SettingsScope({
    required SettingsController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static SettingsController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SettingsScope>();
    if (scope == null || scope.notifier == null) {
      throw StateError('SettingsScope is missing from the widget tree.');
    }
    return scope.notifier!;
  }
}
