import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app.dart';
import 'core/accessibility/settings_controller.dart';
import 'core/progress/progress_controller.dart';
import 'core/purchase/purchase_controller.dart';
import 'core/storage/entitlement_storage.dart';
import 'core/storage/progress_storage.dart';
import 'core/storage/settings_storage.dart';
import 'data/learning_catalog_bootstrap.dart';
import 'domain/models/app_settings.dart';
import 'shared/widgets/celebration_screen_fx.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(CelebrationLottieAssets.warmUp());
  await LearningCatalogBootstrap.ensureLoaded();

  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  if (defaultTargetPlatform == TargetPlatform.android) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarContrastEnforced: false,
      ),
    );
  }

  final storage = SettingsStorage();
  var initial = const AppSettings();
  try {
    initial = await storage.load();
  } catch (error, stack) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stack,
        library: 'main',
        context: ErrorDescription('while starting Mimi Learning World'),
      ),
    );
  }

  final progressStorage = ProgressStorage();
  final progress = await progressStorage.load();
  final progressController = ProgressController(
    storage: progressStorage,
    initial: progress,
  );

  PurchaseController? purchaseController;
  if (defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS) {
    final entitlements = EntitlementStorage();
    final snapshot = await entitlements.loadSnapshot();
    purchaseController = PurchaseController(
      storage: entitlements,
      unlocked: snapshot.unlocked,
      source: snapshot.source,
    );
    purchaseController.initialise();
  }

  final controller = SettingsController(storage: storage, initial: initial);
  runApp(
    MimiLearningWorldApp(
      settingsController: controller,
      progressController: progressController,
      purchaseController: purchaseController,
    ),
  );
}