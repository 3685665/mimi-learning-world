import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/constants/app_constants.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/purchase/purchase_controller.dart';
import '../../core/purchase/purchase_scope.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/navigation/tap_guard.dart';
import '../../shared/services/parent_store_service.dart';
import '../home/world_play.dart';
import '../paywall/paywall_screen.dart';

/// Grown-up zone: thanks, premium, reset, and legal links in one calm block.
class ParentSettingsSection extends StatelessWidget {
  const ParentSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settingsController = SettingsScope.of(context);
    final locale = l10n.localeName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ParentSubheading(title: LearnCopy.of(context, 'parentSupportHeading')),
        Text(
          LearnCopy.of(context, 'parentStoreIntro'),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.mutedInk,
                height: 1.35,
              ),
        ),
        const SizedBox(height: 10),
        _ParentActionTile(
          icon: Icons.star_rounded,
          iconColor: const Color(0xFFE5A100),
          iconBg: const Color(0xFFFFF3D6),
          title: LearnCopy.of(context, 'parentRateMe'),
          subtitle: LearnCopy.of(context, 'parentRateHint'),
          onTap: () => _runStoreAction(
            context,
            () => ParentStoreService.rateOnStore(locale),
          ),
        ),
        const SizedBox(height: 8),
        _ParentActionTile(
          icon: Icons.favorite_rounded,
          iconColor: const Color(0xFFFF8FAB),
          iconBg: AppColors.blush.withValues(alpha: 0.45),
          title: LearnCopy.of(context, 'parentShareMe'),
          subtitle: LearnCopy.of(context, 'parentShareHint'),
          onTap: () => _runStoreAction(
            context,
            () => ParentStoreService.shareApp(locale),
          ),
        ),
        if (PurchaseScope.maybeOf(context) != null) ...[
          const SizedBox(height: 18),
          const Divider(height: 1),
          const SizedBox(height: 14),
          _ParentSubheading(title: LearnCopy.of(context, 'sectionUnlock')),
          const _ParentUnlockSection(),
        ],
        const SizedBox(height: 18),
        const Divider(height: 1),
        const SizedBox(height: 14),
        _ParentSubheading(title: LearnCopy.of(context, 'parentMoreHeading')),
        OutlinedButton.icon(
          icon: const Icon(Icons.restart_alt_rounded, size: 20),
          label: Text(l10n.resetSettings),
          onPressed: () async {
            await settingsController.reset();
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.resetDone)),
              );
            }
          },
        ),
        const SizedBox(height: 8),
        _ParentLinkRow(
          icon: Icons.privacy_tip_outlined,
          label: LearnCopy.of(context, 'legalPrivacy'),
          url: AppConstants.privacyPolicyUrl,
        ),
        _ParentLinkRow(
          icon: Icons.description_outlined,
          label: LearnCopy.of(context, 'legalTerms'),
          url: AppConstants.termsOfUseUrl,
        ),
        const SizedBox(height: 12),
        Text(
          l10n.aboutBody,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.mutedInk,
                height: 1.35,
              ),
        ),
      ],
    );
  }

  static Future<void> _runStoreAction(
    BuildContext context,
    Future<void> Function() action,
  ) async {
    try {
      await action();
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(LearnCopy.of(context, 'parentStoreUnavailable')),
          ),
        );
      }
    }
  }
}

class _ParentSubheading extends StatelessWidget {
  const _ParentSubheading({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
      ),
    );
  }
}

class _ParentActionTile extends StatelessWidget {
  const _ParentActionTile({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFAFFFCF8),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.mutedInk,
                            height: 1.25,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: AppColors.mutedInk.withValues(alpha: 0.8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ParentLinkRow extends StatelessWidget {
  const _ParentLinkRow({
    required this.icon,
    required this.label,
    required this.url,
  });

  final IconData icon;
  final String label;
  final String url;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      leading: Icon(icon, size: 22, color: AppColors.mutedInk),
      title: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w600,
            ),
      ),
      trailing: const Icon(Icons.open_in_new_rounded, size: 18),
      onTap: () async {
        final uri = Uri.parse(url);
        if (!await launchUrl(uri, mode: LaunchMode.externalApplication) &&
            context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(LearnCopy.of(context, 'parentStoreUnavailable'))),
          );
        }
      },
    );
  }
}

class _ParentUnlockSection extends StatelessWidget {
  const _ParentUnlockSection();

  @override
  Widget build(BuildContext context) {
    final controller = PurchaseScope.maybeOf(context);
    if (controller == null) {
      return const SizedBox.shrink();
    }

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (controller.unlocked) {
          return ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(
              Icons.verified_rounded,
              color: Color(0xFF5EAE96),
            ),
            title: Text(LearnCopy.of(context, 'unlockSettingsDone')),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.softYellow.withValues(alpha: 0.85),
                foregroundColor: AppColors.ink,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              icon: const Icon(Icons.lock_open_rounded),
              label: Text(LearnCopy.of(context, 'unlockSettings')),
              onPressed: () => NavLock.guard(() async {
                await Navigator.of(context).push(
                  storybookRoute(context, const PaywallScreen()),
                );
              }),
            ),
            TextButton(
              onPressed: controller.busy ? null : controller.restore,
              child: Text(
                controller.phase == PurchasePhase.restoring
                    ? LearnCopy.of(context, 'unlockRestoring')
                    : LearnCopy.of(context, 'unlockRestore'),
              ),
            ),
          ],
        );
      },
    );
  }
}