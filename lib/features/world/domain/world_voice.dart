import 'package:flutter/widgets.dart';

import '../../../core/accessibility/settings_scope.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/l10n/l10n_lookup.dart';
import '../../../shared/services/learn_voice.dart';
import '../l10n/world_copy.dart';

/// Spoken feedback for market play — short, calm, no failure tone.
abstract final class WorldVoice {
  static bool _hintsOn(BuildContext context) =>
      SettingsScope.of(context).settings.hintsEnabled;

  static Future<void> sayProductName(
    BuildContext context,
    String productId,
  ) async {
    final settings = SettingsScope.of(context).settings;
    final name = WorldCopy.product(context, productId);
    await LearnVoice.sayText(
      settings: settings,
      localeCode: settings.localeCode,
      text: name,
    );
  }

  static Future<void> hintShoppingListTarget(
    BuildContext context,
    String? productId,
  ) async {
    if (productId == null || !_hintsOn(context)) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    final lead = WorldCopy.of(context, 'world_hint_list');
    final name = WorldCopy.product(context, productId);
    await LearnVoice.sayText(
      settings: settings,
      localeCode: settings.localeCode,
      text: '$lead $name',
    );
  }

  static Future<void> hintFindTarget(
    BuildContext context,
    String? productId,
  ) async {
    if (productId == null || !_hintsOn(context)) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    final lead = WorldCopy.of(context, 'world_hint_find');
    final name = WorldCopy.product(context, productId);
    await LearnVoice.sayText(
      settings: settings,
      localeCode: settings.localeCode,
      text: '$lead $name',
    );
  }

  static Future<void> hintMemoryPair(
    BuildContext context,
    String? productId,
  ) async {
    if (productId == null || !_hintsOn(context)) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    final lead = WorldCopy.of(context, 'world_hint_memory');
    final name = WorldCopy.product(context, productId);
    await LearnVoice.sayText(
      settings: settings,
      localeCode: settings.localeCode,
      text: '$lead $name',
    );
  }

  static Future<void> hintCountTarget(BuildContext context, int count) async {
    if (count <= 0 || !_hintsOn(context)) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    final lead = WorldCopy.of(context, 'world_hint_count');
    await LearnVoice.sayText(
      settings: settings,
      localeCode: settings.localeCode,
      text: '$lead $count',
    );
  }

  static Future<void> hintPickColor(BuildContext context) =>
      hintAskColor(context);

  static Future<void> hintAskColor(BuildContext context) async {
    final settings = SettingsScope.of(context).settings;
    final text = WorldCopy.of(context, 'world_hint_color');
    await LearnVoice.sayText(
      settings: settings,
      localeCode: settings.localeCode,
      text: text,
    );
  }

  /// Names the picture, then asks for its main color — easier for non-readers.
  static Future<void> hintColorRound(
    BuildContext context,
    String productId,
  ) async {
    if (productId.isEmpty) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    await sayProductName(context, productId);
    if (!context.mounted) {
      return;
    }
    final follow = WorldCopy.of(context, 'world_hint_color_after_name');
    await LearnVoice.sayText(
      settings: settings,
      localeCode: settings.localeCode,
      text: follow,
    );
  }

  static Future<void> hintSizeCompareRound(BuildContext context) async {
    if (!_hintsOn(context)) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    final text = WorldCopy.of(context, 'world_size_match_hint');
    await LearnVoice.sayText(
      settings: settings,
      localeCode: settings.localeCode,
      text: text,
    );
  }

  static Future<void> hintColorName(
    BuildContext context,
    String colorId,
  ) async {
    if (!_hintsOn(context)) {
      return;
    }
    final settings = SettingsScope.of(context).settings;
    final name = localizeItem(AppLocalizations.of(context), colorId);
    await LearnVoice.sayText(
      settings: settings,
      localeCode: settings.localeCode,
      text: name,
    );
  }

}
