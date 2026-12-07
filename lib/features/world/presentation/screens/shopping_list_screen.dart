import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/accessibility/settings_scope.dart';
import '../../../../core/theme/app_motion.dart';
import '../../../../domain/models/play_mode.dart';
import '../../../../features/game/play_toys.dart';
import '../../../../shared/navigation/play_screen_audio.dart';
import '../../../../shared/services/audio_service.dart';
import '../../../../shared/services/feedback_service.dart';
import '../../../../shared/widgets/play_stage.dart';
import '../../data/world_catalog.dart';
import '../../domain/game/shopping_list_session.dart';
import '../../domain/models/world_game_mode.dart';
import '../../domain/models/world_product.dart';
import '../../domain/world_voice.dart';
import '../../l10n/world_copy.dart';
import '../widgets/cart_fly_support.dart';
import '../widgets/market_cart_panel.dart';
import '../widgets/market_shopping_list_panel.dart';
import '../widgets/product_shelf_tile.dart';
import '../widgets/world_play_chrome.dart';
import '../widgets/world_shelf_grid.dart';

/// Find the three things on the list and put them in the cart.
///
/// Layout: the list and the cart share one column on the start side (what to
/// get, what I have), the shelf takes everything else. Nothing is overlaid,
/// so no product ever hides under a panel.
class ShoppingListScreen extends StatefulWidget {
  const ShoppingListScreen({super.key, required this.categoryId});

  final String categoryId;

  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen>
    with TickerProviderStateMixin {
  late ShoppingListSession _session;
  var _burstTick = 0;
  var _celebrating = false;
  String? _shakeId;
  late AnimationController _shake;
  final GlobalKey _cartKey = GlobalKey();
  final Map<String, GlobalKey> _tileKeys = {};
  CartFlyPayload? _fly;

  bool get _inputLocked => _fly != null || _celebrating;

  @override
  void initState() {
    super.initState();
    _session = ShoppingListSession.newRound(categoryId: widget.categoryId);
    _shake = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
  }

  @override
  void dispose() {
    PlayScreenAudio.stop();
    _shake.dispose();
    super.dispose();
  }

  GlobalKey _keyFor(String productId) =>
      _tileKeys.putIfAbsent(productId, GlobalKey.new);

  Future<void> _finishCollect(String productId) async {
    if (!mounted || _celebrating) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    final feedback = FeedbackService(settings);
    if (!_session.collect(productId)) {
      return;
    }
    feedback.tapNow();
    unawaited(feedback.playSuccessSound());
    unawaited(feedback.success());
    unawaited(AudioHub.instance.sparkle(settings));
    setState(() => _burstTick++);

    if (!_session.isComplete) {
      return;
    }
    _celebrating = true;
    final motion = AppMotion.fromSettings(settings);
    await WorldPlayChrome.celebrateRoundAndAdvance(
      context,
      motion: motion,
      onAdvance: () {
        if (!mounted) {
          return;
        }
        setState(() {
          _session = _session.nextRound();
          _burstTick = 0;
          _celebrating = false;
          _fly = null;
          _tileKeys.clear();
        });
      },
    );
    if (mounted) {
      _celebrating = false;
    }
  }

  Future<void> _onProductTap(String productId) async {
    if (_inputLocked || !_session.hasRound) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    final feedback = FeedbackService(settings);
    final motion = AppMotion.fromSettings(settings);

    if (_session.isCollected(productId)) {
      feedback.tapNow();
      return;
    }

    if (_session.isTarget(productId)) {
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) {
        return;
      }
      final tileKey = _keyFor(productId);
      final start = globalWidgetCenter(tileKey);
      final end = globalWidgetCenter(_cartKey);
      final product = _session.product(productId);
      final canFly =
          !motion.isQuiet &&
          start != null &&
          end != null &&
          product != null &&
          _fly == null;
      if (canFly) {
        setState(() {
          _fly = CartFlyPayload(product: product, start: start, end: end);
        });
        return;
      }
      await _finishCollect(productId);
      return;
    }

    await feedback.gentleMiss();
    if (!mounted) {
      return;
    }
    unawaited(
      WorldVoice.hintShoppingListTarget(context, _session.activeTargetId),
    );
    setState(() => _shakeId = productId);
    await _shake.forward(from: 0);
    if (mounted) {
      setState(() => _shakeId = null);
    }
  }

  void _onFlyFinished(String productId) {
    if (!mounted) {
      return;
    }
    setState(() => _fly = null);
    unawaited(_finishCollect(productId));
  }

  List<WorldProduct> _cartProducts() {
    return [
      for (final id in _session.targetIds)
        if (_session.isCollected(id)) _session.product(id),
    ].whereType<WorldProduct>().toList();
  }

  @override
  Widget build(BuildContext context) {
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
    final category = WorldCatalog.categoryById(widget.categoryId);
    final tint = category?.themeColor ?? Theme.of(context).colorScheme.primary;

    return PlayStage(
      pictureOnly: true,
      picturePadding: const EdgeInsets.fromLTRB(10, 2, 10, 8),
      backdrop: WorldPlayChrome.backdrop(
        context,
        widget.categoryId,
        playMode: PlayMode.match,
        gameMode: WorldGameModeId.shoppingList,
      ),
      leading: WorldPlayChrome.homeLeading(context),
      overlay: [
        if (_burstTick > 0)
          CelebrationBurst(
            key: ValueKey(_burstTick),
            motion: motion,
            big: _session.isComplete,
          ),
        if (_fly != null)
          Builder(
            builder: (overlayContext) => buildCartFlyOverlay(
              overlayContext: overlayContext,
              fly: _fly!,
              motion: motion,
              tint: tint,
              onFinished: () => _onFlyFinished(_fly!.product.id),
              artSize: WorldPlayChrome.shelfArtSize * 0.72,
            ),
          ),
      ],
      child: !_session.hasRound
          ? Center(
              child: Text(
                WorldCopy.of(context, 'world_try_again'),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final stageW = constraints.maxWidth;
                final stageH = constraints.maxHeight;
                final compact =
                    StageMetrics.maybeOf(context)?.compact ?? stageH < 320;
                const gap = 12.0;
                final listWidth = (stageW * 0.28).clamp(196.0, 250.0);

                final layout = WorldPlayChrome.shoppingListShelfLayout(
                  stageWidth: stageW - listWidth - gap,
                  stageHeight: stageH,
                  itemCount: _session.shelfProductIds.length,
                );

                final shelfGrid = SizedBox(
                  width: layout.gridWidth,
                  height: layout.gridHeight,
                  child: WorldShelfGrid(
                    itemCount: _session.shelfProductIds.length,
                    crossAxisCount: layout.crossAxisCount,
                    childAspectRatio: layout.aspectRatio,
                    padding: EdgeInsets.zero,
                    spacing: 10,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final id = _session.shelfProductIds[index];
                      final product = _session.product(id);
                      if (product == null) {
                        return const SizedBox.shrink();
                      }
                      final collected = _session.isCollected(id);
                      final flying = _fly?.product.id == id;
                      return KeyedSubtree(
                        key: _keyFor(id),
                        child: ProductShelfTile(
                          product: product,
                          tint: tint,
                          artSize: layout.artSize,
                          selected: false,
                          dimmed: collected || flying,
                          shaking: _shakeId == id,
                          shakeAnimation: _shake,
                          onTap: _inputLocked || collected || flying
                              ? null
                              : () => _onProductTap(id),
                        ),
                      );
                    },
                  ),
                );

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: listWidth,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: LayoutBuilder(
                              builder: (context, c) => MarketShoppingListPanel(
                                session: _session,
                                tint: tint,
                                compact: compact,
                                width: listWidth,
                                height: c.maxHeight,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          MarketCartBar(
                            cartKey: _cartKey,
                            tint: tint,
                            products: _cartProducts(),
                            totalSlots: _session.targetIds.length,
                            compact: compact,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: gap),
                    Expanded(
                      child: ClipRect(child: Center(child: shelfGrid)),
                    ),
                  ],
                );
              },
            ),
    );
  }
}
