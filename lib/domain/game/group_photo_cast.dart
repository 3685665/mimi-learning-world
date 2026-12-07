// GENERATED — clothes catalog group photo casts.

import '../../features/clothes_catalog/data/clothes_category_ids.dart';

abstract final class GroupPhotoCast {
  static const casts = <String, List<String>>{
    'tops': ['t_shirt', 'sweater', 'hoodie', 'cardigan', 'polo_shirt', 'long_sleeve_shirt', 'vest', 'striped_shirt', 'blouse', 'turtleneck'],
    'bottoms': ['jeans', 'shorts', 'leggings', 'skirt', 'sweatpants', 'overalls', 'joggers', 'tutu_skirt', 'cargo_pants', 'tights'],
    'dresses': ['party_dress', 'princess_dress', 'sundress', 'floral_dress', 'striped_dress', 'denim_dress', 't_shirt_dress', 'overall_dress', 'ballet_outfit', 'pinafore'],
    'outerwear': ['winter_coat', 'raincoat', 'puffer_jacket', 'denim_jacket', 'fleece_jacket', 'windbreaker', 'wool_coat', 'poncho', 'bomber_jacket', 'snow_suit'],
    'footwear': ['sneakers', 'boots', 'sandals', 'rain_boots', 'slippers', 'ballet_shoes', 'flip_flops', 'winter_boots', 'ankle_socks', 'house_shoes'],
    'hats_hands': ['beanie', 'sun_hat', 'scarf', 'mittens', 'gloves', 'baseball_cap', 'hair_bow', 'earmuffs', 'headband', 'bucket_hat'],
    'sleepwear': ['pajamas', 'onesie', 'robe', 'footed_pajamas', 'nightshirt', 'slipper_socks', 'pajama_top', 'warm_pajamas', 'blanket_sleeper', 'sleep_sack'],
    'swim_sport': ['swimsuit', 'soccer_jersey', 'track_suit', 'rash_guard', 'goggles', 'swim_cap', 'gym_shorts', 'leotard', 'sports_socks', 'water_shoes'],
    'dress_up': ['superhero_cape', 'crown', 'sunglasses', 'backpack', 'belt', 'bow_tie', 'fairy_wings', 'bracelet', 'necklace', 'costume_mask'],
  };

  static List<String> ids(String categoryId) {
    final key = ClothesCategoryIds.normalize(categoryId);
    final cast = casts[key];
    if (cast == null || cast.length != 10) {
      throw ArgumentError('Unknown or incomplete group photo cast: $categoryId');
    }
    return cast;
  }
}
