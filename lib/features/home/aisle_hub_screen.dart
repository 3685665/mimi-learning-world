import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/theme/app_motion.dart';
import '../../domain/models/play_mode.dart';
import '../../shared/navigation/play_screen_audio.dart';
import '../../shared/navigation/tap_guard.dart';
import '../../shared/services/feedback_service.dart';
import '../../domain/models/signature_game_mode.dart';
import '../world/domain/models/world_game_mode.dart';
import 'home_hub_reference_layout.dart';
import 'home_menu_scenery.dart';
import 'home_menu_widgets.dart';
import 'world_play.dart';
import 'world_play_intent.dart';

/// Game picker — horizontal carousel of max-size square slides on the midline.
class AisleHubScreen extends StatefulWidget {
  const AisleHubScreen({super.key, required this.categoryId});

  final String categoryId;

  @override
  State<AisleHubScreen> createState() => _AisleHubScreenState();
}

class _AisleHubScreenState extends State<AisleHubScreen> with TapGuard {
  PageController? _carousel;
  double? _carouselViewport;

  @override
  void dispose() {
    _carousel?.dispose();
    PlayScreenAudio.stop();
    super.dispose();
  }

  PageController _pageController(double viewportFraction) {
    if (_carousel == null || _carouselViewport != viewportFraction) {
      _carousel?.dispose();
      _carousel = PageController(viewportFraction: viewportFraction);
      _carouselViewport = viewportFraction;
    }
    return _carousel!;
  }

  Future<void> _play(WorldPlayIntent intent) async {
    FeedbackService(SettingsScope.of(context).settings).tapNow();
    await guardNav(() {
      if (!mounted) {
        return Future<void>.value();
      }
      return openWorldPlay(
        context,
        categoryId: widget.categoryId,
        intent: intent,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    final intents = WorldPlayIntent.all;

    return Scaffold(
      backgroundColor: HomeMenuScenery.baseColor,
      body: SafeArea(
        top: false,
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screen = Size(constraints.maxWidth, constraints.maxHeight);
            final metrics = HomeHubReferenceLayout.slideMetrics(screen);
            final controller = _pageController(metrics.viewportFraction);

            return Stack(
              clipBehavior: Clip.none,
              children: [
                HomeMenuPlateBackdrop(
                  motion: motion,
                  categoryId: widget.categoryId,
                ),
                Positioned(
                  key: const Key('hub-game-carousel'),
                  left: 0,
                  right: 0,
                  top: metrics.laneTop,
                  height: metrics.side,
                  child: PageView.builder(
                    controller: controller,
                    clipBehavior: Clip.none,
                    padEnds: false,
                    itemCount: intents.length,
                    itemBuilder: (context, index) {
                      final intent = intents[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: HomeHubReferenceLayout.slideGap / 2,
                        ),
                        child: SizedBox(
                          width: metrics.side,
                          height: metrics.side,
                          child: _ActivityCard(
                            motion: motion,
                            index: index,
                            intent: intent,
                            onTap: () => _play(intent),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Positioned.fromRect(
                  rect: HomeHubReferenceLayout.backButtonRect(screen),
                  child: Center(
                    child: HomeMenuHubBackButton(
                      onPressed: () => PlayScreenAudio.popHome(context),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.motion,
    required this.index,
    required this.intent,
    required this.onTap,
  });

  final AppMotion motion;
  final int index;
  final WorldPlayIntent intent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = ActivityStyle.of(context, intent);
    final sceneId = _sceneId(intent);
    return HomeMenuActivityCard(
      key: Key('activity-${intent.storageKey}'),
      motion: motion,
      index: index,
      tint: _hubTint(intent),
      label: style.label,
      art: _ActivityArt(sceneId: sceneId),
      onTap: onTap,
      emphasized: true,
    );
  }
}

class _ActivityArt extends StatelessWidget {
  const _ActivityArt({required this.sceneId});

  final String sceneId;

  @override
  Widget build(BuildContext context) {
    return HomeMenuCardIllustration(
      paths: [homeMenuActivityIllustrationAsset(sceneId)],
      fit: BoxFit.contain,
    );
  }
}

String _sceneId(WorldPlayIntent intent) {
  return switch (intent) {
    MarketGameIntent(mode: WorldGameModeId.findTheProduct) => 'find',
    MarketGameIntent(mode: WorldGameModeId.countProducts) => 'count',
    MarketGameIntent(mode: WorldGameModeId.sizeCompare) => 'size',
    MarketGameIntent(mode: WorldGameModeId.colorMatching) => 'colors',
    MarketGameIntent(mode: WorldGameModeId.memory) => 'memory',
    MarketGameIntent(mode: WorldGameModeId.shoppingList) => 'list',
    MarketGameIntent() => 'find',
    ClassicPlayIntent(mode: PlayMode.explore) => 'explore',
    ClassicPlayIntent(mode: PlayMode.listen) => 'listen',
    ClassicPlayIntent(mode: PlayMode.match) => 'match',
    ClassicPlayIntent(mode: PlayMode.puzzle) => 'puzzle',
    ClassicPlayIntent(mode: PlayMode.color) => 'paint',
    SignatureGameIntent(mode: SignatureGameModeId.pictureWord) => 'picture_word',
    SignatureGameIntent(mode: SignatureGameModeId.groupPhoto) => 'group_photo',
    SignatureGameIntent(mode: SignatureGameModeId.wordSticker) => 'word_sticker',
    SignatureGameIntent() => 'listen',
  };
}

Color _hubTint(WorldPlayIntent intent) {
  return switch (intent) {
    MarketGameIntent(:final mode) => switch (mode) {
      WorldGameModeId.shoppingList => const Color(0xFFD8ECD4),
      WorldGameModeId.findTheProduct => const Color(0xFFF3E8A8),
      WorldGameModeId.countProducts => const Color(0xFFC8E8B0),
      WorldGameModeId.sizeCompare => const Color(0xFFF0E0C8),
      WorldGameModeId.colorMatching => const Color(0xFFF5D0DC),
      WorldGameModeId.memory => const Color(0xFFC4DCF5),
    },
    ClassicPlayIntent(:final mode) => switch (mode) {
      PlayMode.explore => const Color(0xFFB8E4F0),
      PlayMode.listen => const Color(0xFFF8E0E6),
      PlayMode.match => const Color(0xFFD8C8F0),
      PlayMode.puzzle => const Color(0xFFF5D8B0),
      PlayMode.color => const Color(0xFFD0EEC0),
    },
    SignatureGameIntent(:final mode) => switch (mode) {
      SignatureGameModeId.pictureWord => const Color(0xFFE8D4F8),
      SignatureGameModeId.groupPhoto => const Color(0xFFC8E4FF),
      SignatureGameModeId.wordSticker => const Color(0xFFFFD8E8),
    },
  };
}
