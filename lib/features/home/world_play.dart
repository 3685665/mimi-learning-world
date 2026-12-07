import 'package:flutter/material.dart';

import '../../core/accessibility/settings_scope.dart';
import '../../core/l10n/learn_copy.dart';
import '../../core/progress/progress_scope.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_motion.dart';
import '../../data/catalogs/category_previews.dart';
import '../../domain/models/play_mode.dart';
import '../../shared/navigation/play_screen_audio.dart';
import '../coloring/color_screen.dart';
import '../explore/explore_screen.dart';
import '../game/game_screen.dart';
import '../puzzle/puzzle_screen.dart';
import '../quiz/quiz_screen.dart';
import '../world/domain/models/world_game_mode.dart';
import '../world/l10n/world_copy.dart';
import '../world/presentation/screens/color_matching_screen.dart';
import '../world/presentation/screens/count_products_screen.dart';
import '../world/presentation/screens/find_product_screen.dart';
import '../world/presentation/screens/memory_screen.dart';
import '../world/presentation/screens/shopping_list_screen.dart';
import '../world/presentation/screens/size_compare_screen.dart';
import '../signature/presentation/signature_game_screen.dart';
import '../../domain/models/signature_game_mode.dart';
import 'world_play_intent.dart';

class PlayModeStyle {
  const PlayModeStyle({
    required this.color,
    required this.label,
    required this.hint,
    required this.sceneCategory,
    required this.previewItemId,
  });

  final Color color;
  final String label;
  final String hint;
  final String sceneCategory;
  final String previewItemId;

  static PlayModeStyle of(BuildContext context, PlayMode mode) {
    return switch (mode) {
      PlayMode.explore => PlayModeStyle(
        color: AppColors.babyBlue,
        label: LearnCopy.of(context, 'explore'),
        hint: LearnCopy.of(context, 'exploreDoor'),
        sceneCategory: 'fruits',
        previewItemId: CategoryPreviews.forPlayMode(PlayMode.explore),
      ),
      PlayMode.match => PlayModeStyle(
        color: AppColors.mint,
        label: LearnCopy.of(context, 'match'),
        hint: LearnCopy.of(context, 'matchDoor'),
        sceneCategory: 'snacks',
        previewItemId: CategoryPreviews.forPlayMode(PlayMode.match),
      ),
      PlayMode.listen => PlayModeStyle(
        color: AppColors.peach,
        label: LearnCopy.of(context, 'listenPlay'),
        hint: LearnCopy.of(context, 'listenDoor'),
        sceneCategory: 'drinks',
        previewItemId: CategoryPreviews.forPlayMode(PlayMode.listen),
      ),
      PlayMode.color => PlayModeStyle(
        color: AppColors.blush,
        label: LearnCopy.of(context, 'colorPlay'),
        hint: LearnCopy.of(context, 'colorDoor'),
        sceneCategory: 'vegetables',
        previewItemId: CategoryPreviews.forPlayMode(PlayMode.color),
      ),
      PlayMode.puzzle => PlayModeStyle(
        color: AppColors.lavender,
        label: LearnCopy.of(context, 'puzzlePlay'),
        hint: LearnCopy.of(context, 'puzzleDoor'),
        sceneCategory: 'bakery',
        previewItemId: CategoryPreviews.forPlayMode(PlayMode.puzzle),
      ),
    };
  }
}

class MarketGameModeStyle {
  const MarketGameModeStyle({
    required this.color,
    required this.label,
    required this.previewItemId,
  });

  final Color color;
  final String label;
  final String previewItemId;

  static MarketGameModeStyle of(
    BuildContext context,
    WorldGameModeId mode,
  ) {
    final color = switch (mode) {
      WorldGameModeId.shoppingList => AppColors.mint,
      WorldGameModeId.findTheProduct => AppColors.babyBlue,
      WorldGameModeId.memory => const Color(0xFFD4B8E8),
      WorldGameModeId.colorMatching => AppColors.blush,
      WorldGameModeId.countProducts => const Color(0xFFB8D4F0),
      WorldGameModeId.sizeCompare => const Color(0xFFE8D8B8),
    };
    return MarketGameModeStyle(
      color: color,
      label: WorldCopy.of(context, mode.localizationKey),
      previewItemId: CategoryPreviews.forMarketGame(mode),
    );
  }
}

/// Label, tint, and preview art for one activity card.
class ActivityStyle {
  const ActivityStyle({
    required this.color,
    required this.label,
    required this.previewItemId,
  });

  final Color color;
  final String label;
  final String previewItemId;

  static ActivityStyle of(BuildContext context, WorldPlayIntent intent) {
    return switch (intent) {
      ClassicPlayIntent(:final mode) => () {
        final style = PlayModeStyle.of(context, mode);
        return ActivityStyle(
          color: style.color,
          label: style.label,
          previewItemId: style.previewItemId,
        );
      }(),
      MarketGameIntent(:final mode) => () {
        final style = MarketGameModeStyle.of(context, mode);
        return ActivityStyle(
          color: style.color,
          label: style.label,
          previewItemId: style.previewItemId,
        );
      }(),
      SignatureGameIntent(:final mode) => () {
        final style = SignatureGameModeStyle.of(context, mode);
        return ActivityStyle(
          color: style.color,
          label: style.label,
          previewItemId: style.previewItemId,
        );
      }(),
    };
  }
}

class SignatureGameModeStyle {
  const SignatureGameModeStyle({
    required this.color,
    required this.label,
    required this.previewItemId,
  });

  final Color color;
  final String label;
  final String previewItemId;

  static SignatureGameModeStyle of(
    BuildContext context,
    SignatureGameModeId mode,
  ) {
    final color = switch (mode) {
      SignatureGameModeId.pictureWord => const Color(0xFFE8D4F8),
      SignatureGameModeId.groupPhoto => const Color(0xFFC8E4FF),
      SignatureGameModeId.wordSticker => const Color(0xFFFFD8E8),
    };
    return SignatureGameModeStyle(
      color: color,
      label: WorldCopy.of(context, mode.localizationKey),
      previewItemId: CategoryPreviews.forSignatureGame(mode),
    );
  }
}

/// Opens the game for [intent] in [categoryId] and remembers the choice.
Future<void> openWorldPlay(
  BuildContext context, {
  required String categoryId,
  required WorldPlayIntent intent,
}) async {
  final page = switch (intent) {
    ClassicPlayIntent(:final mode) => switch (mode) {
      PlayMode.explore => ExploreScreen(categoryId: categoryId),
      PlayMode.match => GameScreen(categoryId: categoryId),
      PlayMode.listen => QuizScreen(categoryId: categoryId),
      PlayMode.color => ColorScreen(categoryId: categoryId),
      PlayMode.puzzle => PuzzleScreen(categoryId: categoryId),
    },
    MarketGameIntent(:final mode) => switch (mode) {
      WorldGameModeId.shoppingList => ShoppingListScreen(
        categoryId: categoryId,
      ),
      WorldGameModeId.findTheProduct => FindProductScreen(
        categoryId: categoryId,
      ),
      WorldGameModeId.memory => MemoryScreen(categoryId: categoryId),
      WorldGameModeId.colorMatching => ColorMatchingScreen(
        categoryId: categoryId,
      ),
      WorldGameModeId.countProducts => CountProductsScreen(
        categoryId: categoryId,
      ),
      WorldGameModeId.sizeCompare => SizeCompareScreen(
        categoryId: categoryId,
      ),
    },
    SignatureGameIntent(:final mode) => SignatureGameScreen(
      categoryId: categoryId,
      mode: mode,
    ),
  };
  final progress = ProgressScope.maybeOf(context);
  if (progress != null) {
    // Not awaited: the write is a detail, the game should open at once.
    progress.noteLastPlayed(
      categoryId: categoryId,
      activity: intent.storageKey,
    );
  }
  await Navigator.of(context).push(storybookRoute(context, page));
}

Route<void> storybookRoute(BuildContext context, Widget page) {
  final motion = AppMotion.fromSettings(SettingsScope.of(context).settings);
  return PageRouteBuilder<void>(
    pageBuilder: (_, _, _) => PlayRouteShell(child: page),
    transitionDuration: motion.isQuiet
        ? Duration.zero
        : const Duration(milliseconds: 420),
    reverseTransitionDuration: motion.isQuiet
        ? Duration.zero
        : const Duration(milliseconds: 260),
    transitionsBuilder: (context, animation, secondary, child) {
      if (motion.isQuiet) {
        return child;
      }
      // The new page pops up from below with a soft spring, like a card being
      // placed on the table; on the way out it simply sinks and fades.
      final fade = CurvedAnimation(
        parent: animation,
        curve: const Interval(0, 0.6, curve: Curves.easeOut),
        reverseCurve: Curves.easeInCubic,
      );
      final spring = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: fade,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.08),
            end: Offset.zero,
          ).animate(spring),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.9, end: 1).animate(spring),
            child: child,
          ),
        ),
      );
    },
  );
}
