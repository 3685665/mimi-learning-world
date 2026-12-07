import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/theme/app_motion.dart';
import '../../shared/services/audio_service.dart';
import '../../shared/services/learn_voice.dart';
import 'menu_sky_handoff.dart';
import 'unified_menu_sky.dart';

/// Widget-test opening: brand title card, then home (no bundled MP4).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  var _showHome = false;
  var _warmed = false;
  MenuSkyController? _menuSky;
  var _menuSkyReady = false;

  @override
  void dispose() {
    _menuSky?.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final settings = SettingsScope.of(context).settings;
    final motion = AppMotion.fromSettings(settings);
    if (!_menuSkyReady) {
      _menuSkyReady = true;
      _menuSky = MenuSkyController(vsync: this, quiet: motion.isQuiet);
      _menuSky!.resetBrandEntrance(quiet: motion.isQuiet);
    }
    if (_warmed) {
      return;
    }
    _warmed = true;
    LearnVoice.warmUp(settings);
    AudioHub.instance.warmUp();
  }

  @override
  Widget build(BuildContext context) {
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    final menuSky = _menuSky!;

    return MenuSkyHandoff(
      motion: motion,
      menuSky: menuSky,
      showHome: _showHome,
      onStartPressed: () => setState(() => _showHome = true),
      onMenuHome: () => setState(() {
        _showHome = false;
        menuSky.resetBrandEntrance(quiet: motion.isQuiet);
      }),
    );
  }
}
