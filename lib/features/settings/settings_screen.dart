import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/constants/app_constants.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import '../../core/theme/app_surfaces.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/difficulty.dart';
import '../../shared/services/learn_voice.dart';
import '../../shared/services/voice_service.dart';
import 'parent_settings_section.dart';
import '../../shared/widgets/home_atmosphere.dart';
import '../../shared/widgets/soft_circle_button.dart';
import '../world/data/world_backgrounds.dart';
import '../world/presentation/widgets/market_scene_backdrop.dart';

/// The grown-up screen: language and voice, sound, play, look, and the unlock.
///
/// Everything sits in a handful of cards so a parent can find the one switch
/// they came for without reading a long list. It is still an adult screen —
/// plain labels, real switches — because the person here can read.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = SettingsScope.of(context);
    final settings = controller.settings;
    final motion = AppMotion.fromSettings(settings);

    var step = 0;
    Duration stagger() => Duration(milliseconds: 55 * step++);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        fit: StackFit.expand,
        children: [
          MarketSceneBackdrop(
            kind: MarketBackdropKind.aisleGallery,
            motion: motion,
            tintOverride: AppColors.peach,
          ),
          // Grown-up reading screen: calm the scene so the copy stays legible.
          IgnorePointer(
            child: ColoredBox(color: Colors.white.withValues(alpha: 0.5)),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                  children: [
                    Row(
                      children: [
                        SoftCircleButton(
                          tooltip: l10n.close,
                          icon: Icons.arrow_back_rounded,
                          background: AppSurfaces.frostedBlush,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            l10n.settings,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _Card(
                      motion: motion,
                      delay: stagger(),
                      icon: Icons.translate_rounded,
                      color: AppColors.lavender,
                      title: l10n.language,
                      children: [
                        _LanguagePicker(settings: settings),
                        const SizedBox(height: 12),
                        _VoiceSection(settings: settings),
                      ],
                    ),
                    _Card(
                      motion: motion,
                      delay: stagger(),
                      icon: Icons.volume_up_rounded,
                      color: AppColors.peach,
                      title: LearnCopy.of(context, 'sectionSound'),
                      children: [
                        _Toggle(
                          label: l10n.sound,
                          icon: Icons.graphic_eq_rounded,
                          value: settings.soundEnabled,
                          onChanged: (value) => controller.update(
                            settings.copyWith(soundEnabled: value),
                          ),
                        ),
                        _Toggle(
                          label: l10n.music,
                          icon: Icons.music_note_rounded,
                          value: settings.musicEnabled,
                          onChanged: (value) => controller.update(
                            settings.copyWith(musicEnabled: value),
                          ),
                        ),
                        _Toggle(
                          label: l10n.haptics,
                          icon: Icons.vibration_rounded,
                          value: settings.hapticsEnabled,
                          onChanged: (value) => controller.update(
                            settings.copyWith(hapticsEnabled: value),
                          ),
                        ),
                      ],
                    ),
                    _Card(
                      motion: motion,
                      delay: stagger(),
                      icon: Icons.sports_esports_rounded,
                      color: AppColors.mint,
                      title: LearnCopy.of(context, 'sectionPlay'),
                      children: [
                        _Toggle(
                          label: l10n.hints,
                          icon: Icons.lightbulb_rounded,
                          value: settings.hintsEnabled,
                          onChanged: (value) => controller.update(
                            settings.copyWith(hintsEnabled: value),
                          ),
                        ),
                        _Toggle(
                          label: LearnCopy.of(context, 'guidedWorlds'),
                          icon: Icons.route_rounded,
                          value: settings.guidedWorlds,
                          onChanged: (value) => controller.update(
                            settings.copyWith(guidedWorlds: value),
                          ),
                        ),
                        _Choice<DifficultyLevel>(
                          title: l10n.difficulty,
                          selected: settings.difficulty,
                          segments: [
                            (DifficultyLevel.easy, l10n.difficultyEasy),
                            (DifficultyLevel.medium, l10n.difficultyMedium),
                            (DifficultyLevel.advanced, l10n.difficultyAdvanced),
                          ],
                          onChanged: (value) => controller.update(
                            settings.copyWith(difficulty: value),
                          ),
                        ),
                      ],
                    ),
                    _Card(
                      motion: motion,
                      delay: stagger(),
                      icon: Icons.auto_awesome_rounded,
                      color: AppColors.blush,
                      title: LearnCopy.of(context, 'sectionLook'),
                      children: [
                        _Toggle(
                          label: l10n.animation,
                          icon: Icons.animation_rounded,
                          value: settings.animationEnabled,
                          onChanged: (value) => controller.update(
                            settings.copyWith(animationEnabled: value),
                          ),
                        ),
                        _Toggle(
                          label: l10n.reducedMotion,
                          icon: Icons.slow_motion_video_rounded,
                          value: settings.reducedMotion,
                          onChanged: (value) => controller.update(
                            settings.copyWith(reducedMotion: value),
                          ),
                        ),
                        _Choice<VisualEffectsIntensity>(
                          title: l10n.visualEffects,
                          selected: settings.visualEffects,
                          segments: [
                            (VisualEffectsIntensity.low, l10n.visualLow),
                            (VisualEffectsIntensity.medium, l10n.visualMedium),
                            (VisualEffectsIntensity.high, l10n.visualHigh),
                          ],
                          onChanged: (value) => controller.update(
                            settings.copyWith(visualEffects: value),
                          ),
                        ),
                        _Choice<TextSizeOption>(
                          title: l10n.textSize,
                          selected: settings.textSize,
                          segments: [
                            (TextSizeOption.small, l10n.textSmall),
                            (TextSizeOption.medium, l10n.textMedium),
                            (TextSizeOption.large, l10n.textLarge),
                          ],
                          onChanged: (value) => controller.update(
                            settings.copyWith(textSize: value),
                          ),
                        ),
                      ],
                    ),
                    _Card(
                      motion: motion,
                      delay: stagger(),
                      icon: Icons.shield_moon_rounded,
                      color: AppColors.lavender,
                      title: LearnCopy.of(context, 'sectionParents'),
                      children: const [
                        ParentSettingsSection(),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({
    required this.motion,
    required this.delay,
    required this.icon,
    required this.color,
    required this.title,
    required this.children,
  });

  final AppMotion motion;
  final Duration delay;
  final IconData icon;
  final Color color;
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SweetPopIn(
      motion: motion,
      delay: delay,
      beginScale: 0.94,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Material(
          color: const Color(0xF2FFFCF8),
          elevation: 4,
          shadowColor: color.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(26),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.65),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 20, color: AppColors.ink),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...children,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Toggle extends StatelessWidget {
  const _Toggle({
    required this.label,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      secondary: Icon(icon, color: AppColors.mutedInk),
      title: Text(label),
      subtitle: Text(
        value ? l10n.onLabel : l10n.offLabel,
        style: Theme.of(context).textTheme.bodySmall
            ?.copyWith(color: AppColors.mutedInk),
      ),
      value: value,
      onChanged: onChanged,
    );
  }
}

class _Choice<T> extends StatelessWidget {
  const _Choice({
    required this.title,
    required this.selected,
    required this.segments,
    required this.onChanged,
  });

  final String title;
  final T selected;
  final List<(T, String)> segments;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
          ),
          const SizedBox(height: 8),
          SegmentedButton<T>(
            showSelectedIcon: false,
            segments: [
              for (final (value, label) in segments)
                ButtonSegment(value: value, label: Text(label)),
            ],
            selected: {selected},
            onSelectionChanged: (value) => onChanged(value.first),
          ),
        ],
      ),
    );
  }
}

class _LanguagePicker extends StatelessWidget {
  const _LanguagePicker({required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final controller = SettingsScope.of(context);
    final value =
        AppConstants.supportedLocales.any(
          (locale) => locale.languageCode == settings.localeCode,
        )
        ? settings.localeCode
        : AppConstants.defaultLocaleCode;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          underline: const SizedBox.shrink(),
          borderRadius: BorderRadius.circular(16),
          items: [
            for (final locale in AppConstants.supportedLocales)
              DropdownMenuItem(
                value: locale.languageCode,
                child: Text(
                  AppConstants.languageNames[locale.languageCode] ??
                      locale.languageCode,
                ),
              ),
          ],
          onChanged: (next) async {
            if (next == null) {
              return;
            }
            await controller.update(settings.copyWith(localeCode: next));
          },
        ),
      ),
    );
  }
}

/// Hears the chosen language and, when the device has more than one voice
/// for it, lets the parent pick the one that sounds most like a person.
///
/// Speech depends on voices installed by the operating system, not on the
/// app, so this is also where a parent learns that a language pack is
/// missing and what to do about it.
class _VoiceSection extends StatefulWidget {
  const _VoiceSection({required this.settings});

  final AppSettings settings;

  @override
  State<_VoiceSection> createState() => _VoiceSectionState();
}

class _VoiceSectionState extends State<_VoiceSection> {
  VoiceAvailability _availability = VoiceAvailability.unknown;
  String? _voiceName;
  List<VoiceOption> _options = const [];
  var _usesLifelike = true;

  @override
  void initState() {
    super.initState();
    _check();
  }

  @override
  void didUpdateWidget(covariant _VoiceSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.settings.localeCode != widget.settings.localeCode ||
        oldWidget.settings.preferredVoices != widget.settings.preferredVoices) {
      _check();
    }
  }

  Future<void> _check() async {
    final locale = widget.settings.localeCode;
    await VoiceHub.instance.refreshCatalogue(force: true);
    VoiceHub.instance.setPreferredVoices(widget.settings.preferredVoices);
    final result = await VoiceHub.instance.availability(locale);
    final name = await VoiceHub.instance.voiceName(locale);
    final options = await VoiceHub.instance.options(locale);
    final lifelike = await VoiceHub.instance.usesLifelikeVoice(locale);
    if (mounted) {
      setState(() {
        _availability = result;
        _voiceName = name;
        _options = options;
        _usesLifelike = lifelike;
      });
    }
  }

  void _choose(String? voiceName) {
    final controller = SettingsScope.of(context);
    controller.update(
      widget.settings.withPreferredVoice(widget.settings.localeCode, voiceName),
    );
  }

  static String _voiceChoiceLabel(BuildContext context, VoiceOption option) {
    return switch (option.gender) {
      VoiceGender.female => LearnCopy.of(context, 'voiceFemale'),
      VoiceGender.male => LearnCopy.of(context, 'voiceMale'),
      VoiceGender.unknown => option.label,
    };
  }

  static bool _isVoiceSelected({
    required String? chosen,
    required VoiceOption option,
    required String? activeName,
  }) {
    if (chosen != null) {
      return chosen == option.name;
    }
    if (activeName != null) {
      return activeName == option.name;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings = widget.settings;
    final chosen = settings.preferredVoiceFor(settings.localeCode);
    final preview = AppLocalizations.of(context).mimiName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.tonalIcon(
          icon: const Icon(Icons.volume_up_rounded),
          label: Text(LearnCopy.of(context, 'voiceTest')),
          onPressed: () => LearnVoice.sayText(
            settings: settings,
            localeCode: settings.localeCode,
            text: preview,
          ),
        ),
        if (_availability == VoiceAvailability.missing)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              LearnCopy.of(context, 'voiceMissing'),
              style: theme.textTheme.bodySmall,
            ),
          )
        else if (_voiceName != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              LearnCopy.of(context, 'voiceUsing', name: _voiceName!),
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.mutedInk,
              ),
            ),
          ),
        if (_availability == VoiceAvailability.ready && !_usesLifelike)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              LearnCopy.of(context, 'voiceQualityTip'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.mutedInk,
              ),
            ),
          ),
        if (_options.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            LearnCopy.of(context, 'voicePick'),
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 4),
          for (final option in _options)
            _VoiceRow(
              label: _voiceChoiceLabel(context, option),
              selected: _isVoiceSelected(
                chosen: chosen,
                option: option,
                activeName: _voiceName,
              ),
              lifelike: option.lifelike,
              onSelect: () => _choose(option.name),
              onTry: () => VoiceHub.instance.preview(
                preview,
                localeCode: settings.localeCode,
                voice: option,
              ),
            ),
        ],
      ],
    );
  }
}

class _VoiceRow extends StatelessWidget {
  const _VoiceRow({
    required this.label,
    required this.selected,
    required this.lifelike,
    required this.onSelect,
    this.onTry,
  });

  final String label;
  final bool selected;
  final bool lifelike;
  final VoidCallback onSelect;
  final VoidCallback? onTry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: selected
          ? AppColors.lavender.withValues(alpha: 0.35)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onSelect,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 4, 4, 4),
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
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: AppColors.ink,
                  ),
                ),
              ),
              if (lifelike)
                const Padding(
                  padding: EdgeInsets.only(right: 4),
                  child: Icon(
                    Icons.star_rounded,
                    size: 18,
                    color: Color(0xFFE6C25A),
                  ),
                ),
              if (onTry != null)
                IconButton(
                  tooltip: LearnCopy.of(context, 'voiceTry'),
                  icon: const Icon(Icons.play_circle_fill_rounded),
                  color: theme.colorScheme.primary,
                  onPressed: onTry,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

