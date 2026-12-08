import 'package:flutter_test/flutter_test.dart';
import 'package:mimi_learning_world/data/learning_catalog_bootstrap.dart';
import 'package:mimi_learning_world/features/world/data/world_catalog.dart';
import 'package:mimi_learning_world/features/world/domain/game/color_matching_session.dart';
import 'package:mimi_learning_world/features/world/domain/game/product_accent_colors.dart';
import 'package:mimi_learning_world/features/world/presentation/widgets/world_play_chrome.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await LearningCatalogBootstrap.ensureLoaded();
  });

  test('colors_shapes color matching round is playable', () {
    final cat = WorldCatalog.categoryById('colors_shapes');
    expect(cat, isNotNull);
    expect(cat!.products, isNotEmpty);

    final withColor = [
      for (final p in cat.products)
        if (ProductAccentColors.hasDominantColor(p.id)) p.id,
    ];
    expect(withColor.length, greaterThanOrEqualTo(3), reason: withColor.toString());

    final session = ColorMatchingSession.newRound(categoryId: 'colors_shapes');
    expect(session.shelfProductIds, hasLength(3));
    expect(session.isPlayable, isTrue);
    for (final id in session.shelfProductIds) {
      expect(WorldCatalog.productById(id), isNotNull);
    }
  });

  test('color shelf art fits a short phone stage', () {
    const width = 640.0;
    const height = 88.0;
    final art = WorldPlayChrome.colorMatchingShelfArtSize(
      width: width,
      height: height,
    );
    expect(art, greaterThan(24));
    expect(art, lessThan(height));
  });
}