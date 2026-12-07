import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/l10n/l10n_lookup.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/progress/progress_scope.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_surfaces.dart';
import '../../core/theme/play_typography.dart';
import '../../data/catalogs/game_catalog.dart';
import '../../domain/models/play_mode.dart';
import '../../shared/navigation/play_screen_audio.dart';
import '../../shared/services/feedback_service.dart';
import '../../shared/services/learn_voice.dart';
import '../../shared/widgets/home_atmosphere.dart';
import '../../shared/widgets/item_illustration.dart';
import '../../shared/widgets/play_picture_frame.dart';
import '../../shared/widgets/play_stage.dart';
import '../world/presentation/widgets/world_play_chrome.dart';

/// Fills the stage with the biggest framed picture that still fits arrows and
/// the name under it.
@immutable
class _ExploreStageLayout {
  const _ExploreStageLayout({
    required this.artSide,
    required this.frameInset,
    required this.arrowSize,
    required this.labelBand,
  });

  final double artSide;
  final double frameInset;
  final double arrowSize;
  final double labelBand;

  static const _arrowGap = 8.0;
  static const _labelGap = 6.0;

  double get frameSide => artSide + frameInset * 2;

  double get cornerRadius => (artSide * 0.07).clamp(16.0, 32.0);

  double get arrowReserve =>
      arrowSize <= 0 ? 0.0 : arrowSize * 2 + _arrowGap * 2;

  static _ExploreStageLayout forStage(
    Size size, {
    required bool promo,
    required bool compact,
  }) {
    if (promo) {
      const inset = 8.0;
      final side = math
          .min(size.shortestSide * 0.94, size.width * 0.88)
          .clamp(240.0, 820.0);
      return _ExploreStageLayout(
        artSide: side - inset * 2,
        frameInset: inset,
        arrowSize: 0,
        labelBand: 0,
      );
    }

    final labelBand = compact ? 34.0 : 40.0;
    final arrowSize = compact ? 52.0 : 60.0;
    final maxFrame = math.min(
      size.width - arrowSize * 2 - _arrowGap * 2,
      size.height - labelBand - _labelGap,
    );

    var inset = (maxFrame * 0.028).clamp(4.0, 11.0);
    var art = maxFrame - inset * 2;

    if (art < 120 && maxFrame > 140) {
      inset = 4;
      art = maxFrame - inset * 2;
    }

    art = art.clamp(120.0, 920.0);

    return _ExploreStageLayout(
      artSide: art,
      frameInset: inset,
      arrowSize: arrowSize,
      labelBand: labelBand,
    );
  }
}

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.categoryId,
    this.startItemId,
    this.promoCapture = false,
  });

  final String categoryId;
  final String? startItemId;
  final bool promoCapture;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final PageController _pages;
  final _seen = <String>{};
  var _index = 0;
  var _started = false;

  /// Bumped every time the picture is asked to speak, so it can bounce back.
  var _reactions = 0;

  /// Cancels stale [LearnVoice] calls when the child swipes quickly.
  var _presentGeneration = 0;

  @override
  void initState() {
    super.initState();
    final items = GameCatalog.byId(widget.categoryId).items;
    final start = widget.startItemId == null
        ? 0
        : items.indexWhere((item) => item.id == widget.startItemId);
    _index = start < 0 ? 0 : start;
    _pages = PageController(initialPage: _index);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) {
      return;
    }
    _started = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _presentCurrent();
    });
  }

  @override
  void dispose() {
    PlayScreenAudio.stop();
    _pages.dispose();
    super.dispose();
  }

  Future<void> _presentCurrent() async {
    final generation = ++_presentGeneration;
    PlayScreenAudio.supersedeSpeech();
    final settings = SettingsScope.of(context).settings;
    final l10n = AppLocalizations.of(context);
    final items = GameCatalog.byId(widget.categoryId).items;
    final item = items[_index];
    final name = localizeItem(l10n, item.id);
    _seen.add(item.id);
    await ProgressScope.maybeOf(context)?.collect(item.id);
    if (!mounted || generation != _presentGeneration) {
      return;
    }
    await LearnVoice.sayName(
      settings: settings,
      localeCode: settings.localeCode,
      itemId: item.id,
      name: name,
      onAfterCue: () {
        if (!mounted || generation != _presentGeneration) {
          return;
        }
        setState(() => _reactions++);
      },
    );
    if (!mounted || generation != _presentGeneration) {
      return;
    }
    if (_seen.length >= items.length) {
      await ProgressScope.maybeOf(context)?.markExplore(widget.categoryId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = SettingsScope.of(context).settings;
    final motion = AppMotion.fromSettings(settings);
    final category = GameCatalog.byId(widget.categoryId);
    final items = category.items;

    void goNext() {
      FeedbackService(settings).tap();
      final next = (_index + 1).clamp(0, items.length - 1);
      if (next == _index && _index == items.length - 1) {
        PlayScreenAudio.popHome(context);
        return;
      }
      _pages.animateToPage(next, duration: motion.page, curve: motion.curve);
    }

    void goBack() {
      if (_index == 0) {
        return;
      }
      FeedbackService(settings).tap();
      _pages.animateToPage(
        _index - 1,
        duration: motion.page,
        curve: motion.curve,
      );
    }

    final promo = widget.promoCapture;

    return PlayStage(
      pictureOnly: true,
      promoCapture: promo,
      backdrop: WorldPlayChrome.backdrop(
        context,
        category.id,
        playMode: PlayMode.explore,
      ),
      leading: promo ? null : const StageBackButton(),
      actions: promo
          ? const []
          : [
              StageButton(
                tooltip: LearnCopy.of(context, 'tapToHear'),
                icon: Icons.volume_up_rounded,
                onPressed: _presentCurrent,
              ),
            ],
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxHeight < 300;
          final layout = _ExploreStageLayout.forStage(
            Size(constraints.maxWidth, constraints.maxHeight),
            promo: promo,
            compact: compact,
          );
          final frameTint = category.themeColor;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (!promo)
                _PageArrow(
                  icon: Icons.chevron_left_rounded,
                  tooltip: MaterialLocalizations.of(context)
                      .previousPageTooltip,
                  size: layout.arrowSize,
                  enabled: _index > 0,
                  onPressed: goBack,
                ),
              if (!promo) SizedBox(width: _ExploreStageLayout._arrowGap),
              Expanded(
                child: PageView.builder(
                  controller: _pages,
                  itemCount: items.length,
                  onPageChanged: (index) {
                    setState(() => _index = index);
                    _presentCurrent();
                  },
                  itemBuilder: (context, index) {
                    final current = items[index];
                    final label = localizeItem(l10n, current.id);
                    final picture = ItemIllustration(
                      itemId: current.id,
                      size: layout.artSide,
                    );
                    final framed = PlayPictureFrame(
                      tint: frameTint,
                      width: layout.frameSide,
                      height: layout.frameSide,
                      cornerRadius: layout.cornerRadius,
                      frameInset: layout.frameInset,
                      child: picture,
                    );
                    return Center(
                      child: SweetTap(
                        motion: motion,
                        depth: 0.05,
                        onTap: _presentCurrent,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            index == _index
                                ? PopPulse(
                                    trigger: _reactions,
                                    motion: motion,
                                    child: SweetBob(
                                      motion: motion,
                                      amplitude: 4,
                                      wobble: 0.012,
                                      child: framed,
                                    ),
                                  )
                                : framed,
                            if (!promo) ...[
                              SizedBox(height: _ExploreStageLayout._labelGap),
                              ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxWidth: layout.frameSide + 24,
                                ),
                                child: Text(
                                  label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: context.playType.sectionTitle,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (!promo) SizedBox(width: _ExploreStageLayout._arrowGap),
              if (!promo)
                _PageArrow(
                  icon: Icons.chevron_right_rounded,
                  tooltip: LearnCopy.of(context, 'nextWord'),
                  size: layout.arrowSize,
                  enabled: true,
                  onPressed: goNext,
                ),
            ],
          );
        },
      ),
    );
  }
}

/// A big soft arrow either side of the picture. Swiping works too, but an
/// arrow is the first thing a two-year-old finds.
class _PageArrow extends StatelessWidget {
  const _PageArrow({
    required this.icon,
    required this.tooltip,
    required this.size,
    required this.enabled,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final double size;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final iconSize = size * 0.6;
    return Opacity(
      opacity: enabled ? 1 : 0.3,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: AppSurfaces.frostedBlush,
          shape: const CircleBorder(),
          elevation: 2,
          shadowColor: const Color(0x22000000),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: enabled ? onPressed : null,
            child: SizedBox(
              width: size,
              height: size,
              child: Icon(icon, size: iconSize, color: AppColors.ink),
            ),
          ),
        ),
      ),
    );
  }
}
