import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/purchase/legal_links.dart';
import '../../core/purchase/premium_access.dart';
import '../../core/purchase/purchase_controller.dart';
import '../../core/purchase/purchase_scope.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_surfaces.dart';
import '../../domain/models/mimi_mood.dart';
import '../../shared/widgets/home_atmosphere.dart';
import '../../shared/widgets/mimi_bunny.dart';
import '../../shared/widgets/soft_circle_button.dart';
import '../../shared/navigation/tap_guard.dart';
import '../caregiver_gate/caregiver_gate.dart';
import '../home/world_play.dart';
import '../world/data/world_backgrounds.dart';
import '../world/presentation/widgets/market_scene_backdrop.dart';

/// Shows the premium plans to a parent.
///
/// Always opened through [openPaywall] so the caregiver gate runs first, which
/// is what both stores require of an app aimed at children.
class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  var _asked = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_asked) {
      return;
    }
    _asked = true;
    // The price may not have arrived at launch; ask once more now that a
    // parent is actually looking.
    PurchaseScope.maybeOf(context)?.refreshProduct();
  }

  @override
  Widget build(BuildContext context) {
    final controller = PurchaseScope.maybeOf(context);
    final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        fit: StackFit.expand,
        children: [
          MarketSceneBackdrop(
            kind: MarketBackdropKind.home,
            motion: motion,
            tintOverride: AppColors.premiumSoft,
          ),
          // Grown-up reading screen: calm the scene so the copy stays legible.
          IgnorePointer(
            child: ColoredBox(color: Colors.white.withValues(alpha: 0.58)),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 4, 16, 0),
                  child: Row(
                    children: [
                      SoftCircleButton(
                        key: const Key('paywall-close'),
                        tooltip: MaterialLocalizations.of(context)
                            .closeButtonTooltip,
                        icon: Icons.close_rounded,
                        background: AppSurfaces.frostedBlush,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      Expanded(
                        child: Text(
                          LearnCopy.of(context, 'unlockGrownUp'),
                          textAlign: TextAlign.end,
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(color: AppColors.mutedInk),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: controller == null
                      ? Center(
                          child: Container(
                            margin: const EdgeInsets.all(24),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 20,
                            ),
                            constraints: const BoxConstraints(maxWidth: 420),
                            decoration: AppSurfaces.playCard(
                              tint: AppColors.premium,
                              radius: 24,
                            ),
                            child: Text(
                              LearnCopy.of(context, 'unlockStoreOffline'),
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.ink,
                                  ),
                            ),
                          ),
                        )
                      : ListenableBuilder(
                          listenable: controller,
                          builder: (context, _) =>
                              _Body(controller: controller, motion: motion),
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.controller, required this.motion});

  final PurchaseController controller;
  final AppMotion motion;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unlocked = controller.unlocked;

    var step = 0;
    Duration stagger() => Duration(milliseconds: 60 * step++);

    // Mimi's side: the picture, the headline and the three promises.
    final pitch = <Widget>[
      SweetPopIn(
        motion: motion,
        delay: stagger(),
        child: _Hero(unlocked: unlocked, motion: motion),
      ),
      const SizedBox(height: 14),
      SweetPopIn(
        motion: motion,
        delay: stagger(),
        child: Text(
          LearnCopy.of(context, unlocked ? 'unlockThanks' : 'unlockTitle'),
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
          ),
        ),
      ),
      const SizedBox(height: 6),
      SweetPopIn(
        motion: motion,
        delay: stagger(),
        child: Text(
          LearnCopy.of(context, 'unlockSubtitle'),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.mutedInk),
        ),
      ),
      const SizedBox(height: 14),
      SweetPopIn(
        motion: motion,
        delay: stagger(),
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            _Chip(
              icon: Icons.block_rounded,
              color: AppColors.blush,
              label: LearnCopy.of(context, 'unlockChipNoAds'),
            ),
            _Chip(
              icon: Icons.family_restroom_rounded,
              color: AppColors.mint,
              label: LearnCopy.of(context, 'unlockChipParents'),
            ),
            _Chip(
              icon: Icons.event_busy_rounded,
              color: AppColors.softYellow,
              label: LearnCopy.of(context, 'unlockChipCancel'),
            ),
          ],
        ),
      ),
    ];

    // The parent's side: benefits, plan cards, price, and the small print.
    final details = <Widget>[
      Material(
        color: const Color(0xF2FFFCF8),
        elevation: 6,
        shadowColor: AppColors.lavender.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(28),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: Column(
            children: [
              _Benefit(
                motion: motion,
                delay: stagger(),
                icon: Icons.public_rounded,
                color: AppColors.babyBlue,
                text: LearnCopy.of(
                  context,
                  'unlockBenefitWorlds',
                  count: PremiumAccess.premiumCategoryCount,
                ),
              ),
              _Benefit(
                motion: motion,
                delay: stagger(),
                icon: Icons.palette_rounded,
                color: AppColors.blush,
                text: LearnCopy.of(context, 'unlockBenefitModes'),
              ),
              _Benefit(
                motion: motion,
                delay: stagger(),
                icon: Icons.record_voice_over_rounded,
                color: AppColors.peach,
                text: LearnCopy.of(context, 'unlockBenefitVoices'),
              ),
              _Benefit(
                motion: motion,
                delay: stagger(),
                icon: Icons.wifi_off_rounded,
                color: AppColors.mint,
                text: LearnCopy.of(context, 'unlockBenefitOffline'),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 16),
      if (!unlocked) ...[
        SweetPopIn(
          motion: motion,
          delay: stagger(),
          child: _PlanPicker(controller: controller),
        ),
        const SizedBox(height: 16),
        SweetPopIn(
          motion: motion,
          delay: stagger(),
          child: _BuyButton(controller: controller, motion: motion),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: controller.busy ? null : controller.restore,
          child: Text(
            controller.phase == PurchasePhase.restoring
                ? LearnCopy.of(context, 'unlockRestoring')
                : LearnCopy.of(context, 'unlockRestore'),
          ),
        ),
      ],
      if (controller.phase == PurchasePhase.unavailable)
        _Note(text: LearnCopy.of(context, 'unlockStoreOffline')),
      if (controller.phase == PurchasePhase.loading && !unlocked)
        _Note(text: LearnCopy.of(context, 'unlockPriceLoading')),
      if (controller.restoreFoundNothing)
        _Note(text: LearnCopy.of(context, 'unlockRestoreNone')),
      if (controller.failure != null)
        _Note(text: LearnCopy.of(context, 'unlockProblem')),
      const SizedBox(height: 16),
      Text(
        LearnCopy.of(context, 'unlockFinePrint'),
        textAlign: TextAlign.center,
        style: theme.textTheme.bodySmall?.copyWith(color: AppColors.mutedInk),
      ),
      const SizedBox(height: 6),
      const _LegalRow(),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        // Wide enough for two panes: Mimi stays put on the left while the
        // parent reads and scrolls on the right. Otherwise one column.
        if (constraints.maxWidth < 640) {
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [...pitch, const SizedBox(height: 18), ...details],
                ),
              ),
            ),
          );
        }
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1040),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 12, 16),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: SizedBox(
                          width: 380,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: pitch,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 6,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(12, 4, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: details,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Mimi in a soft halo. Once the unlock is owned she celebrates; before that
/// she simply looks pleased to see a grown-up.
class _Hero extends StatelessWidget {
  const _Hero({required this.unlocked, required this.motion});

  final bool unlocked;
  final AppMotion motion;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 168,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _Halo(motion: motion),
          for (final (dx, dy, size) in const [
            (-72.0, -44.0, 14.0),
            (74.0, -30.0, 12.0),
            (-58.0, 46.0, 10.0),
            (66.0, 50.0, 13.0),
          ])
            Transform.translate(
              offset: Offset(dx, dy),
              child: SparkleTwinkle(motion: motion, size: size),
            ),
          SweetBob(
            motion: motion,
            amplitude: 4,
            child: MimiBunny(
              mood: unlocked ? MimiMood.celebrating : MimiMood.happy,
              motion: motion,
              size: 136,
            ),
          ),
        ],
      ),
    );
  }
}

class _Halo extends StatefulWidget {
  const _Halo({required this.motion});

  final AppMotion motion;

  @override
  State<_Halo> createState() => _HaloState();
}

class _HaloState extends State<_Halo> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
    );
    if (!widget.motion.isQuiet) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = Curves.easeInOut.transform(_controller.value);
        return Container(
          width: 150 + t * 10,
          height: 150 + t * 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                const Color(0xFFFFFCF8).withValues(alpha: 0.95),
                AppColors.lavender.withValues(alpha: 0.55 + t * 0.15),
                AppColors.lavender.withValues(alpha: 0),
              ],
              stops: const [0.45, 0.78, 1],
            ),
          ),
        );
      },
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.icon, required this.color, required this.label});

  final IconData icon;
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0x99FFFFFF), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 6, 12, 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: AppColors.ink),
            const SizedBox(width: 6),
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium
                  ?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink),
            ),
          ],
        ),
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit({
    required this.motion,
    required this.delay,
    required this.icon,
    required this.color,
    required this.text,
  });

  final AppMotion motion;
  final Duration delay;
  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SweetPopIn(
      motion: motion,
      delay: delay,
      beginScale: 0.92,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.6),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.35),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(icon, size: 22, color: AppColors.ink),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Monthly / yearly / lifetime cards. Yearly is the default and carries the
/// free-trial badge; the store itself owns whether the intro offer still applies.
class _PlanPicker extends StatelessWidget {
  const _PlanPicker({required this.controller});

  final PurchaseController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final plan in const [
          PremiumPlan.yearly,
          PremiumPlan.monthly,
          PremiumPlan.lifetime,
        ]) ...[
          if (plan != PremiumPlan.yearly) const SizedBox(height: 8),
          _PlanCard(
            plan: plan,
            selected: controller.selectedPlan == plan,
            product: controller.productFor(plan),
            onTap: controller.busy
                ? null
                : () => controller.selectPlan(plan),
          ),
        ],
      ],
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.plan,
    required this.selected,
    required this.product,
    required this.onTap,
  });

  final PremiumPlan plan;
  final bool selected;
  final ProductDetails? product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleKey = switch (plan) {
      PremiumPlan.monthly => 'unlockPlanMonthly',
      PremiumPlan.yearly => 'unlockPlanYearly',
      PremiumPlan.lifetime => 'unlockPlanLifetime',
    };
    final periodKey = switch (plan) {
      PremiumPlan.monthly => 'unlockPlanPerMonth',
      PremiumPlan.yearly => 'unlockPlanPerYear',
      PremiumPlan.lifetime => 'unlockPlanOnce',
    };
    final borderColor = selected
        ? theme.colorScheme.primary
        : AppColors.lavender.withValues(alpha: 0.55);
    final price = product?.price ?? '…';

    return Material(
      color: selected ? const Color(0xFFFFF7FB) : const Color(0xF2FFFCF8),
      elevation: selected ? 4 : 0,
      shadowColor: AppColors.lavender.withValues(alpha: 0.4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: borderColor, width: selected ? 2.4 : 1.2),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: selected
                    ? theme.colorScheme.primary
                    : AppColors.mutedInk,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            LearnCopy.of(context, titleKey),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                        if (plan == PremiumPlan.yearly) ...[
                          const SizedBox(width: 8),
                          _PlanBadge(
                            label: LearnCopy.of(context, 'unlockBestValue'),
                            color: AppColors.mint,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      LearnCopy.of(context, periodKey),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.mutedInk,
                      ),
                    ),
                    if (plan == PremiumPlan.yearly) ...[
                      const SizedBox(height: 6),
                      _PlanBadge(
                        label: LearnCopy.of(context, 'unlockTrialBadge'),
                        color: AppColors.softYellow,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                price,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlanBadge extends StatelessWidget {
  const _PlanBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
        ),
      ),
    );
  }
}

/// The purchase button, with the store's own price and a slow sheen so it
/// reads as the one thing on the page that does something.
class _BuyButton extends StatefulWidget {
  const _BuyButton({required this.controller, required this.motion});

  final PurchaseController controller;
  final AppMotion motion;

  @override
  State<_BuyButton> createState() => _BuyButtonState();
}

class _BuyButtonState extends State<_BuyButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _sheen;

  @override
  void initState() {
    super.initState();
    _sheen = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );
    if (!widget.motion.isQuiet) {
      _sheen.repeat();
    }
  }

  @override
  void dispose() {
    _sheen.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final theme = Theme.of(context);
    final buying = controller.phase == PurchasePhase.buying;
    final enabled = controller.canBuy;
    final trialCta = controller.selectedPlan == PremiumPlan.yearly;
    final label = LearnCopy.of(
      context,
      trialCta ? 'unlockTrialCta' : 'unlockBuy',
    );

    return Opacity(
      opacity: enabled || buying ? 1 : 0.55,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(24),
        elevation: enabled ? 8 : 0,
        shadowColor: theme.colorScheme.primary.withValues(alpha: 0.45),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        theme.colorScheme.primary,
                        Color.lerp(
                          theme.colorScheme.primary,
                          AppColors.blush,
                          0.45,
                        )!,
                      ],
                    ),
                  ),
                ),
              ),
              if (enabled && !widget.motion.isQuiet)
                Positioned.fill(
                  child: IgnorePointer(
                    child: AnimatedBuilder(
                      animation: _sheen,
                      builder: (context, _) {
                        final x = -1.6 + _sheen.value * 3.2;
                        return DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment(x - 0.5, -1),
                              end: Alignment(x + 0.5, 1),
                              colors: const [
                                Color(0x00FFFFFF),
                                Color(0x55FFFFFF),
                                Color(0x00FFFFFF),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              InkWell(
                key: const Key('paywall-buy'),
                onTap: enabled ? () => controller.buy() : null,
                child: SizedBox(
                  height: 60,
                  child: Center(
                    child: buying
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.6,
                              color: Colors.white,
                            ),
                          )
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                trialCta
                                    ? Icons.celebration_rounded
                                    : Icons.lock_open_rounded,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 10),
                              Flexible(
                                child: Text(
                                  label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              if (controller.price.isNotEmpty && !trialCta) ...[
                                const SizedBox(width: 12),
                                _PricePill(price: controller.price),
                              ],
                            ],
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PricePill extends StatelessWidget {
  const _PricePill({required this.price});

  final String price;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF8),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Text(
          price,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(color: AppColors.ink, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: AppColors.mutedInk),
      ),
    );
  }
}

/// Privacy and terms, which the stores want within reach of the buy button.
class _LegalRow extends StatelessWidget {
  const _LegalRow();

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall?.copyWith(
      color: AppColors.mutedInk,
      decoration: TextDecoration.underline,
      decorationColor: AppColors.mutedInk.withValues(alpha: 0.6),
    );
    final links = <Widget>[
      if (LegalLinks.hasPrivacyPolicy)
        TextButton(
          onPressed: LegalLinks.openPrivacyPolicy,
          child: Text(LearnCopy.of(context, 'legalPrivacy'), style: style),
        ),
      if (LegalLinks.hasTerms)
        TextButton(
          onPressed: LegalLinks.openTerms,
          child: Text(LearnCopy.of(context, 'legalTerms'), style: style),
        ),
    ];
    if (links.isEmpty) {
      return const SizedBox.shrink();
    }
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (var i = 0; i < links.length; i++) ...[
          if (i > 0)
            Text('·', style: style?.copyWith(decoration: TextDecoration.none)),
          links[i],
        ],
      ],
    );
  }
}

/// Runs the caregiver gate and then shows the unlock screen.
Future<void> openPaywall(BuildContext context) async {
  await NavLock.guard(() async {
    if (!await showCaregiverGate(context)) {
      return;
    }
    if (!context.mounted) {
      return;
    }
    await Navigator.of(context)
        .push(storybookRoute(context, const PaywallScreen()));
  });
}

/// A small, gently glinting key for tiles a purchase would open.
///
/// The glint is what tells a child this lock is different from the "earn a
/// sticker first" lock next to it, long before they can read either.
class PremiumKeyBadge extends StatefulWidget {
  const PremiumKeyBadge({super.key, required this.motion, this.size = 16});

  final AppMotion motion;
  final double size;

  @override
  State<PremiumKeyBadge> createState() => _PremiumKeyBadgeState();
}

class _PremiumKeyBadgeState extends State<PremiumKeyBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );
    if (!widget.motion.isQuiet) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final badge = Container(
      padding: const EdgeInsets.all(5),
      decoration: const BoxDecoration(
        color: Color(0xFFFFF1CF),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Icon(
        Icons.vpn_key_rounded,
        size: widget.size,
        color: const Color(0xFFB07A18),
      ),
    );
    if (widget.motion.isQuiet) {
      return badge;
    }
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        // A short glint near the end of each cycle, then rest: a constant
        // wobble would pull the eye away from the pictures.
        final phase = _controller.value;
        final glint = phase > 0.82
            ? math.sin((phase - 0.82) / 0.18 * math.pi)
            : 0.0;
        return Transform.rotate(
          angle: -glint * 0.35,
          child: Transform.scale(scale: 1 + glint * 0.12, child: child),
        );
      },
      child: badge,
    );
  }
}
