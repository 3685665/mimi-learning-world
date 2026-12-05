import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../datasources/mimi_visuals_datasource.dart';
import '../../core/assets/catalog_assets.dart';

final mimiVisualsRepositoryProvider = Provider<MimiVisualsRepository>((ref) {
  return const MimiVisualsRepository(MimiVisualsDatasource());
});

final mimiVisualsProvider = FutureProvider<MimiVisualsDocument>((ref) async {
  return ref.watch(mimiVisualsRepositoryProvider).load();
});

class MimiVisualsRepository {
  const MimiVisualsRepository(this._datasource);

  final MimiVisualsDatasource _datasource;

  Future<MimiVisualsDocument> load() => _datasource.load();

  String categoryAsset(MimiVisualsDocument doc, String categoryId) {
    return doc.categoryImage(categoryId) ??
        CatalogAssets.categoryImage(categoryId);
  }

  String gameAsset(
    MimiVisualsDocument doc, {
    required String categoryId,
    required String gameId,
  }) {
    return doc.gameImage(gameId) ??
        CatalogAssets.gameImage(categoryId: categoryId, gameId: gameId);
  }
}