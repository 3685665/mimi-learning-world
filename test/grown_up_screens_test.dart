import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mimi_learning_world/core/accessibility/settings_controller.dart';
import 'package:mimi_learning_world/core/accessibility/settings_scope.dart';
import 'package:mimi_learning_world/core/l10n/generated/app_localizations.dart';
import 'package:mimi_learning_world/core/storage/settings_storage.dart';
import 'package:mimi_learning_world/domain/models/app_settings.dart';
import 'package:mimi_learning_world/features/paywall/paywall_screen.dart';
import 'package:mimi_learning_world/features/settings/settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<SettingsController> pump(
    WidgetTester tester,
    Widget home, {
    AppSettings initial = const AppSettings(reducedMotion: true),
    bool settle = true,
  }) async {
    SharedPreferences.setMockInitialValues({});
    final controller = SettingsController(
      storage: SettingsStorage(),
      initial: initial,
    );
    await tester.pumpWidget(
      SettingsScope(
        controller: controller,
        child: MaterialApp(
          locale: Locale(initial.localeCode),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: home,
        ),
      ),
    );
    if (settle) {
      await tester.pumpAndSettle();
    } else {
      await tester.pump();
    }
    return controller;
  }

  testWidgets('settings are grouped into cards and switches still work', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 3600);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    final controller = await pump(tester, const SettingsScreen());

    for (final title in ['Sound & voice', 'Play', 'Look & motion']) {
      expect(find.text(title), findsOneWidget, reason: title);
    }
    expect(find.text('All worlds'), findsNothing);

    expect(controller.settings.musicEnabled, isFalse);
    await tester.tap(find.widgetWithText(SwitchListTile, 'Music'));
    await tester.pumpAndSettle();
    expect(controller.settings.musicEnabled, isTrue);
  });

  testWidgets('settings render in a right-to-left language too', (
    tester,
  ) async {
    await pump(
      tester,
      const SettingsScreen(),
      initial: const AppSettings(localeCode: 'ar', reducedMotion: true),
    );
    expect(find.text('الصوت والكلام'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the paywall explains itself when there is no store', (
    tester,
  ) async {
    await pump(tester, const PaywallScreen());
    expect(
      find.text('The store is not available on this device right now.'),
      findsOneWidget,
    );
    expect(find.text('For grown-ups'), findsOneWidget);
  });
}