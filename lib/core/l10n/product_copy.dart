import 'package:flutter/widgets.dart';

import 'generated/app_localizations.dart';
import 'l10n_lookup.dart';

/// Human-readable product names for catalog grids and mini-games.
abstract final class ProductCopy {
  static String name(BuildContext context, String productId) {
    return localizeItem(AppLocalizations.of(context), productId);
  }
}