import 'package:flutter/widgets.dart';

import '../utils/humanize_id.dart';

/// Product labels from source-game asset ids (English default).
abstract final class ProductCopy {
  static String name(BuildContext context, String productId) {
    return humanizeId(productId);
  }
}