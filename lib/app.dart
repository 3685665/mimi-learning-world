import 'package:flutter/material.dart';

import 'core/accessibility/settings_controller.dart';
import 'core/accessibility/settings_scope.dart';
import 'core/l10n/generated/app_localizations.dart';
import 'core/progress/progress_controller.dart';
import 'core/progress/progress_scope.dart';
import 'core/purchase/purchase_controller.dart';
import 'core/purchase/purchase_scope.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/opening_screen.dart';
import 'shared/services/audio_service.dart';

class MimiLearningWorldApp extends StatelessWidget {
  const MimiLearningWorldApp({
    super.key,
    required this.settingsController,
    this.progressController,
    this.purchaseController,
  });

  final SettingsController settingsController;
  final ProgressController? progressController;
  final PurchaseController? purchaseController;

  @override
  Widget build(BuildContext context) {
    Widget app = SettingsScope(
      controller: settingsController,
      child: ListenableBuilder(
        listenable: settingsController,
        builder: (context, _) {
          final settings = settingsController.settings;
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
            theme: AppTheme.light(),
            locale: Locale(settings.localeCode),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(settings.textScale),
                ),
                child: MusicBed(
                  settings: settings,
                  child: child ?? const SizedBox.shrink(),
                ),
              );
            },
            home: const OpeningScreen(),
          );
        },
      ),
    );

    final purchase = purchaseController;
    if (purchase != null) {
      app = PurchaseScope(controller: purchase, child: app);
    }

    final progress = progressController;
    if (progress == null) {
      return app;
    }
    return ProgressScope(controller: progress, child: app);
  }
}