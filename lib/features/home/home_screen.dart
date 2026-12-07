import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/progress/progress_scope.dart';
import '../../core/purchase/paywall_prompt_policy.dart';
import '../../core/purchase/premium_access.dart';
import '../../core/purchase/purchase_scope.dart';
import '../../core/theme/app_colors.dart';
import '../../core/progress/progress_controller.dart';
import '../../core/theme/app_motion.dart';
import '../../data/catalogs/game_catalog.dart';
import '../../shared/navigation/tap_guard.dart';
import '../../shared/services/feedback_service.dart';
import '../../shared/services/learn_voice.dart';
import '../../shared/widgets/home_atmosphere.dart' show SweetPopIn;
import '../../shared/widgets/play_card.dart' show CardBadge;
import '../album/album_screen.dart';
import '../caregiver_gate/caregiver_gate.dart';
import '../explore/explore_screen.dart';
import '../paywall/paywall_screen.dart' show PremiumKeyBadge, openPaywall;
import '../settings/settings_screen.dart';
import '../world/l10n/world_copy.dart';
import 'aisle_hub_screen.dart';
import 'home_menu_scenery.dart';
import 'home_menu_stage.dart';
import 'world_play.dart';

/// Home: fifteen Learning World habitats on the carousel.
///
/// A child taps a category; the hub lists the Clothes play modes (explore,
/// today, and grown-up stay on the bottom dock.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.includeBackdrop = true,
    this.onReturnToStart,
  });

  /// When false, the opening screen already paints the Animals World meadow behind us.
  final bool includeBackdrop;

  /// Returns to the START plate when the menu is embedded in [MenuSkyHandoff].
  final VoidCallback? onReturnToStart;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TapGuard {
  Future<void> _say(String line) {
    final settings = SettingsScope.of(context).settings;
    return LearnVoice.sayText(
      settings: settings,
      localeCode: settings.localeCode,
      text: line,
    );
  }

  /// True when the aisle may be entered; otherwise shows/speaks why not and,
  /// for premium aisles, offers the paywall.
  Future<bool> _ensureOpen(String categoryId) async {
    final settings = SettingsScope.of(context).settings;
    final progress = ProgressScope.maybeOf(context);

    if (PremiumAccess.isLocked(
      categoryId,
      unlocked: PurchaseScope.isUnlocked(context),
    )) {
      final offerPaywall =
          await PaywallPromptPolicy.shouldOfferPaywallOnPremiumLock();
      final line = LearnCopy.of(
        context,
        offerPaywall ? 'lockedPremium' : 'lockedPremiumDefer',
      );
      fireAndForget(_say(line));
      if (offerPaywall) {
        await openPaywall(context);
        if (!mounted || !PurchaseScope.isUnlocked(context)) {
          return false;
        }
      }
      return false;
    }

    if (PremiumAccess.isFree(categoryId)) {
      await PaywallPromptPolicy.markFreeAisleVisited(categoryId);
    }

    final unlocked =
        progress?.isUnlocked(categoryId, guidedWorlds: settings.guidedWorlds) ??
        true;
    if (!unlocked) {
      final line = LearnCopy.of(context, 'lockedWorld');
      fireAndForget(_say(line));
      return false;
    }
    return mounted;
  }

  Future<void> _openAisle(String categoryId) async {
    FeedbackService(SettingsScope.of(context).settings).tapNow();
    await guardNav(() async {
      if (!await _ensureOpen(categoryId) || !mounted) {
        return;
      }
      await Navigator.of(context).push<void>(
        storybookRoute(context, AisleHubScreen(categoryId: categoryId)),
      );
    });
  }

  Future<void> _openStickers() async {
    FeedbackService(SettingsScope.of(context).settings).tapNow();
    await guardNav(() {
      if (!mounted) {
        return Future<void>.value();
      }
      return Navigator.of(context)
          .push(storybookRoute(context, const AlbumScreen()));
    });
  }

  Future<void> _openCaregiver() async {
    FeedbackService(SettingsScope.of(context).settings).tapNow();
    await guardNav(() async {
      final allowed = await showCaregiverGate(context);
      if (!mounted || !allowed) {
        return;
      }
      await Navigator.of(context)
          .push(storybookRoute(context, const SettingsScreen()));
    });
  }

  Future<void> _openDaily() async {
    FeedbackService(SettingsScope.of(context).settings).tapNow();
    await guardNav(_openDailyInner);
  }

  Future<void> _openDailyInner() async {
    final progress = ProgressScope.maybeOf(context);
    final itemId =
        progress?.dailyWordId(
          allowedCategoryIds: PurchaseScope.isUnlocked(context)
              ? null
              : PremiumAccess.freeCategoryIds,
        ) ??
        'dog';
    var categoryId = 'animals';
    for (final category in GameCatalog.all) {
      if (category.items.any((item) => item.id == itemId)) {
        categoryId = category.id;
        break;
      }
    }
    final name = WorldCopy.product(context, itemId);
    await _say(LearnCopy.of(context, 'dailyInvite', name: name));
    if (!mounted) {
      return;
    }
    await Navigator.of(context).push(
      storybookRoute(
        context,
        ExploreScreen(categoryId: categoryId, startItemId: itemId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = SettingsScope.of(context).settings;
    final motion = AppMotion.fromSettings(settings);
    final progress = ProgressScope.maybeOf(context);
    final unlockedAll = PurchaseScope.isUnlocked(context);

    return Scaffold(
      backgroundColor: widget.includeBackdrop
          ? HomeMenuScenery.baseColor
          : Colors.transparent,
      body: HomeMenuStage(
        includeBackdrop: widget.includeBackdrop,
        motion: motion,
        categoryLabel: (id) => WorldCopy.category(context, id),
        onOpenCategory: _openAisle,
        categoryDimmed: (id) =>
            PremiumAccess.isLocked(id, unlocked: unlockedAll) ||
            !(progress?.isUnlocked(
                  id,
                  guidedWorlds: settings.guidedWorlds,
                ) ??
                true),
        starsFor: (id) => progress?.progress.starsFor(id) ?? 0,
        categoryBadge: (id, index) => _badgeForCategory(
          context,
          motion: motion,
          index: index,
          categoryId: id,
          unlockedAll: unlockedAll,
          guidedWorlds: settings.guidedWorlds,
          progress: progress,
        ),
        stickersLabel: LearnCopy.of(context, 'stickersShort'),
        todayLabel: LearnCopy.of(context, 'todayShort'),
        grownUpLabel: LearnCopy.of(context, 'grownUpShort'),
        onStickers: _openStickers,
        onToday: _openDaily,
        onGrownUp: _openCaregiver,
      ),
    );
  }
}

Widget? _badgeForCategory(
  BuildContext context, {
  required AppMotion motion,
  required int index,
  required String categoryId,
  required bool unlockedAll,
  required bool guidedWorlds,
  required ProgressController? progress,
}) {
  if (PremiumAccess.isLocked(categoryId, unlocked: unlockedAll)) {
    return SweetPopIn(
      motion: motion,
      delay: Duration(milliseconds: 200 + 40 * index),
      child: Container(
        width: 28,
        height: 28,
        decoration: const BoxDecoration(
          color: AppColors.premiumSoft,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Color(0x26000000),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: PremiumKeyBadge(motion: motion, size: 16),
      ),
    );
  }
  if (!(progress?.isUnlocked(categoryId, guidedWorlds: guidedWorlds) ??
      true)) {
    return const CardBadge(
      icon: Icons.lock_rounded,
      color: AppColors.lock,
      size: 26,
    );
  }
  return null;
}
