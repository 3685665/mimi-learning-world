import 'package:flutter/foundation.dart';

import '../../data/catalogs/game_catalog.dart';
import '../../data/catalogs/world_lands.dart';
import '../../features/clothes_catalog/data/clothes_category_ids.dart';
import '../../domain/models/play_progress.dart';
import '../storage/progress_storage.dart';

class ProgressController extends ChangeNotifier {
  ProgressController({
    required this.storage,
    PlayProgress initial = const PlayProgress(),
  }) : _progress = initial;

  final ProgressStorage storage;
  PlayProgress _progress;

  PlayProgress get progress => _progress;

  bool isUnlocked(String categoryId, {required bool guidedWorlds}) {
    if (!guidedWorlds) {
      return true;
    }
    final earned = _progress.exploredCategoryIds.length +
        _progress.matchedCategoryIds.length +
        _progress.quizCategoryIds.length;
    final allowed = WorldLands.starterCount + earned;
    final order = WorldLands.unlockOrder;
    final index = order.indexOf(ClothesCategoryIds.normalize(categoryId));
    if (index < 0) {
      return true;
    }
    return index < allowed.clamp(WorldLands.starterCount, order.length);
  }

  /// The picture of the day, optionally drawn only from [allowedCategoryIds].
  String dailyWordId({DateTime? now, Set<String>? allowedCategoryIds}) {
    final date = now ?? DateTime.now();
    final ids = [
      for (final category in GameCatalog.all)
        if (allowedCategoryIds == null ||
            allowedCategoryIds.contains(category.id))
          for (final item in category.items) item.id,
    ];
    if (ids.isEmpty) {
      return 'happy';
    }
    final seed = DateTime(date.year, date.month, date.day)
        .difference(DateTime(2024, 1, 1))
        .inDays;
    return ids[seed.abs() % ids.length];
  }

  Future<void> collect(String itemId) async {
    if (_progress.collectedIds.contains(itemId)) {
      return;
    }
    _progress = _progress.copyWith(
      collectedIds: {..._progress.collectedIds, itemId},
    );
    notifyListeners();
    await storage.save(_progress);
  }

  Future<void> collectMany(Iterable<String> itemIds) async {
    final next = {..._progress.collectedIds, ...itemIds};
    if (next.length == _progress.collectedIds.length) {
      return;
    }
    _progress = _progress.copyWith(collectedIds: next);
    notifyListeners();
    await storage.save(_progress);
  }

  Future<void> markExplore(String categoryId) async {
    if (_progress.exploredCategoryIds.contains(categoryId)) {
      return;
    }
    _progress = _progress.copyWith(
      exploredCategoryIds: {..._progress.exploredCategoryIds, categoryId},
    );
    notifyListeners();
    await storage.save(_progress);
  }

  Future<void> markMatch(String categoryId) async {
    if (_progress.matchedCategoryIds.contains(categoryId)) {
      return;
    }
    _progress = _progress.copyWith(
      matchedCategoryIds: {..._progress.matchedCategoryIds, categoryId},
    );
    notifyListeners();
    await storage.save(_progress);
  }

  Future<void> markQuiz(String categoryId) async {
    if (_progress.quizCategoryIds.contains(categoryId)) {
      return;
    }
    _progress = _progress.copyWith(
      quizCategoryIds: {..._progress.quizCategoryIds, categoryId},
    );
    notifyListeners();
    await storage.save(_progress);
  }

  /// Remembers which aisle and activity the child just opened.
  Future<void> noteLastPlayed({
    required String categoryId,
    required String activity,
  }) async {
    if (_progress.lastPlayedCategoryId == categoryId &&
        _progress.lastPlayedActivity == activity) {
      return;
    }
    _progress = _progress.copyWith(
      lastPlayedCategoryId: categoryId,
      lastPlayedActivity: activity,
    );
    notifyListeners();
    await storage.save(_progress);
  }

  Future<void> noteCorrect() async {
    _progress = _progress.copyWith(correctStreak: _progress.correctStreak + 1);
    notifyListeners();
    await storage.save(_progress);
  }

  Future<void> noteMiss() async {
    if (_progress.correctStreak == 0) {
      return;
    }
    _progress = _progress.copyWith(correctStreak: 0);
    notifyListeners();
    await storage.save(_progress);
  }
}
