import 'package:flutter/widgets.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../clothes_catalog/data/clothes_lexicon.dart';

/// Turkish and English strings for the world play feature.
abstract final class WorldCopy {
  static String of(BuildContext context, String key) {
    return text(AppLocalizations.of(context).localeName, key);
  }

  static String category(BuildContext context, String categoryId) {
    final locale = AppLocalizations.of(context).localeName;
    final label = lookup(locale, categoryId);
    if (label != null && label.isNotEmpty) {
      return label;
    }
  final fromTable = text(locale, categoryId, table: _categories);
  if (fromTable != categoryId) {
    return fromTable;
  }
    return _humanizeId(categoryId);
  }

  static String _humanizeId(String id) {
    return id
        .split('_')
        .where((p) => p.isNotEmpty)
        .map((p) => '${p[0].toUpperCase()}${p.substring(1)}')
        .join(' ');
  }

  static String product(BuildContext context, String productId) {
    final locale = AppLocalizations.of(context).localeName;
    return lookup(locale, productId) ?? text(locale, productId, table: _products);
  }

  /// Category or product label for core [localizeCategory] / [localizeItem].
  static String? lookup(String localeName, String key) {
    final locale = localeName.split('_').first.toLowerCase();
    final tr = locale == 'tr';
    if (ClothesLexicon.categoriesEn.containsKey(key)) {
      return tr
          ? (ClothesLexicon.categoriesTr[key] ??
              ClothesLexicon.categoriesEn[key])
          : ClothesLexicon.categoriesEn[key];
    }
    if (ClothesLexicon.productsEn.containsKey(key)) {
      return tr
          ? (ClothesLexicon.productsTr[key] ?? ClothesLexicon.productsEn[key])
          : ClothesLexicon.productsEn[key];
    }
    if (_categoriesEn.containsKey(key)) {
      return tr
          ? (_categoriesTr[key] ?? _categoriesEn[key])
          : _categoriesEn[key];
    }
    if (_productsEn.containsKey(key)) {
      return tr ? (_productsTr[key] ?? _productsEn[key]) : _productsEn[key];
    }
    return null;
  }

  static String text(
    String localeName,
    String key, {
    Map<String, String>? table,
  }) {
    final locale = localeName.split('_').first.toLowerCase();
    final tr = locale == 'tr';
    final enTable = table == _products
        ? _productsEn
        : (table == _categories ? _categoriesEn : _uiEn);
    final trTable = table == _products
        ? _productsTr
        : (table == _categories ? _categoriesTr : _uiTr);
    if (tr) {
      return trTable[key] ?? enTable[key] ?? key;
    }
    return enTable[key] ?? key;
  }

  static const _uiEn = {
    'game_color_match': 'Colors',
    'game_count_products': 'Count',
    'game_size_compare': 'Big & Small',
    'game_find_product': 'Find it',
    'game_memory': 'Memory',
    'game_checkout': 'Checkout',
    'game_shopping_list': 'Word List',
    'game_picture_word': 'Picture Word',
    'game_group_photo': 'Group Photo',
    'game_talk_bubble': 'What You Hear',
    'game_word_sticker': 'Word Sticker',
    'world_back': 'Back',
    'world_choose_aisle': 'Pick a place',
    'world_choose_game': 'Pick a game',
    'world_coming_soon': 'Soon',
    'world_great_job': 'Great job!',
    'world_list_title': 'Get these',
    'world_find_title': 'Find this one',
    'world_memory_title': 'Find the pairs',
    'world_color_title': 'Colors',
    'world_count_title': 'How many?',
    'world_size_title': 'Big, medium & small',
    'world_size_match_hint': 'Match each picture to its shadow.',
    'world_pick_size_bigger': 'Tap the bigger one',
    'world_pick_size_smaller': 'Tap the smaller one',
    'world_pick_color': 'Tap this color',
    'world_ask_color': 'Tap the same color!',
    'world_color_tap_picture': 'Tap the picture to hear its name',
    'world_color_product_lead': 'Look at',
    'world_pick_number': 'Pick the number',
    'world_mimi_invite': 'Let\'s shop!',
    'world_round_done': 'All done!',
    'world_shelf': 'Shelf',
    'world_try_again': 'Try another',
    'world_explore_hint': 'Tap a picture to hear its name',
    'world_checkout_title': 'Checkout',
    'world_checkout_thanks': 'Thank you! See you again soon!',
    'world_checkout_continue': 'Shop again',
    'world_checkout_total': 'To pay',
    'world_checkout_paid': 'You put',
    'world_checkout_pay': 'Pay',
    'world_checkout_coin_label': 'Mimi coins',
    'world_checkout_tap_coins': 'Tap coins to match the bill',
    'world_checkout_undo': 'Tap the tray to take a coin back',
    'world_checkout_undo_short': 'Tap tray to undo',
    'world_checkout_mimi_hi': 'Mimi\'s checkout',
    'world_checkout_voice_total': 'Pay with Mimi coins:',
    'world_checkout_voice_ready': 'Perfect match!',
    'world_checkout_meter': 'Coin tray',
    'world_checkout_need_more': 'Add more coins',
    'world_checkout_items_title': 'On the bill',
    'world_checkout_match_hint': 'Let\'s pay the right amount!',
    'world_checkout_instruction':
        'Look at the items and put the right coins on the bill.',
    'world_checkout_drop_hint': 'Drag coins here',
    'world_cart_title': 'My cart',
    'world_cart_empty': 'Tap things on the shelf',
    'world_cart_collected': 'In cart',
    'world_hint_list': 'From your list:',
    'world_hint_find': 'Find:',
    'world_hint_memory': 'Find the other:',
    'world_hint_count': 'Count them:',
    'world_hint_size_bigger': 'Tap the bigger picture!',
    'world_hint_size_smaller': 'Tap the smaller picture!',
    'world_hint_color': 'Tap the same color as the circle!',
    'world_hint_color_after_name': 'Tap the matching color!',
  };

  static const _uiTr = {
    'game_color_match': 'Renkler',
    'game_count_products': 'Say',
    'game_size_compare': 'Büyük Küçük',
    'game_find_product': 'Bul',
    'game_memory': 'Hafıza',
    'game_checkout': 'Kasa',
    'game_shopping_list': 'Alışveriş listesi',
    'game_picture_word': 'Resim Kelime',
    'game_group_photo': 'Grup Fotoğrafı',
    'game_talk_bubble': 'Ne Duyuyorsun?',
    'game_word_sticker': 'Kelime Çıkartması',
    'world_back': 'Geri',
    'world_choose_aisle': 'Bölge seç',
    'world_choose_game': 'Oyun seç',
    'world_coming_soon': 'Yakında',
    'world_great_job': 'Harika!',
    'world_list_title': 'Bunları al',
    'world_find_title': 'Bunu bul',
    'world_memory_title': 'Eşleri bul',
    'world_color_title': 'Renkler',
    'world_count_title': 'Kaç tane?',
    'world_size_title': 'Büyük, orta ve küçük',
    'world_size_match_hint': 'Her resmi gölgesine eşleştir.',
    'world_pick_size_bigger': 'Daha büyük olana dokun',
    'world_pick_size_smaller': 'Daha küçük olana dokun',
    'world_pick_color': 'Bu renge dokun',
    'world_ask_color': 'Aynı renge dokun!',
    'world_color_tap_picture': 'Resme dokun, adını dinle',
    'world_color_product_lead': 'Bak',
    'world_pick_number': 'Sayıyı seç',
    'world_mimi_invite': 'Alışveriş yapalım!',
    'world_round_done': 'Tamam!',
    'world_shelf': 'Raf',
    'world_try_again': 'Başka dene',
    'world_explore_hint': 'Resme dokun, adını dinle',
    'world_checkout_title': 'Kasa',
    'world_checkout_thanks': 'Teşekkürler! Yine bekleriz!',
    'world_checkout_continue': 'Yine alışveriş',
    'world_checkout_total': 'Ödeyeceğin',
    'world_checkout_paid': 'Verdiğin',
    'world_checkout_pay': 'Öde',
    'world_checkout_coin_label': 'Mimi parası',
    'world_checkout_tap_coins': 'Paraya dokun, tutarı eşitle',
    'world_checkout_undo': 'Parayı geri almak için tepsiye dokun',
    'world_checkout_undo_short': 'Tepsiye dokun, geri al',
    'world_checkout_mimi_hi': 'Mimi\'nin kasası',
    'world_checkout_voice_total': 'Mimi parasıyla öde:',
    'world_checkout_voice_ready': 'Tutar tuttu!',
    'world_checkout_meter': 'Para tepsisi',
    'world_checkout_need_more': 'Biraz daha para ekle',
    'world_checkout_items_title': 'Fişteki ürünler',
    'world_checkout_match_hint': 'Doğru tutarı ödeyelim!',
    'world_checkout_instruction':
        'Ürünlere bak ve fişe doğru paraları koy.',
    'world_checkout_drop_hint': 'Paraları buraya sürükle',
    'world_cart_title': 'Sepetim',
    'world_cart_empty': 'Raftaki ürüne dokun',
    'world_cart_collected': 'Toplandı',
    'world_hint_list': 'Listende:',
    'world_hint_find': 'Bul:',
    'world_hint_memory': 'Diğerini bul:',
    'world_hint_count': 'Say bakalım:',
    'world_hint_size_bigger': 'Daha büyük resme dokun!',
    'world_hint_size_smaller': 'Daha küçük resme dokun!',
    'world_hint_color': 'Daireyle aynı renge dokun!',
    'world_hint_color_after_name': 'Aynı renge dokun!',
  };

  static const _categoriesEn = {
    'farm': 'Farm',
    'pets': 'Pets',
    'forest': 'Forest',
    'safari': 'Safari',
    'birds': 'Birds',
    'ocean': 'Ocean',
    'bugs': 'Bugs & tiny friends',
    'polar': 'Polar',
    'reptiles': 'Reptiles',
  };

  static const _categoriesTr = {
    'farm': 'Çiftlik',
    'pets': 'Evcil hayvanlar',
    'forest': 'Orman',
    'safari': 'Safari',
    'birds': 'Kuşlar',
    'ocean': 'Deniz',
    'bugs': 'Böcekler',
    'polar': 'Kutup',
    'reptiles': 'Sürüngenler',
  };

  static const _categories = _categoriesEn;

  static const _productsEn = {
    'cow': 'Cow',
    'horse': 'Horse',
    'sheep': 'Sheep',
    'goat': 'Goat',
    'pig': 'Pig',
    'chicken': 'Chicken',
    'rooster': 'Rooster',
    'duck': 'Duck',
    'turkey': 'Turkey',
    'donkey': 'Donkey',
    'rabbit': 'Rabbit',
    'goose': 'Goose',
    'bee': 'Bee',
    'ox': 'Ox',
    'llama': 'Llama',
    'cat': 'Cat',
    'dog': 'Dog',
    'hamster': 'Hamster',
    'budgie': 'Budgie',
    'parrot': 'Parrot',
    'guinea_pig': 'Guinea pig',
    'goldfish': 'Goldfish',
    'turtle': 'Turtle',
    'canary': 'Canary',
    'tropical_fish': 'Tropical fish',
    'chinchilla': 'Chinchilla',
    'ferret': 'Ferret',
    'kitten': 'Kitten',
    'puppy': 'Puppy',
    'corn_snake': 'Corn snake',
    'bear': 'Bear',
    'fox': 'Fox',
    'wolf': 'Wolf',
    'deer': 'Deer',
    'squirrel': 'Squirrel',
    'hedgehog': 'Hedgehog',
    'raccoon': 'Raccoon',
    'moose': 'Moose',
    'wild_boar': 'Wild boar',
    'lynx': 'Lynx',
    'chipmunk': 'Chipmunk',
    'porcupine': 'Porcupine',
    'badger': 'Badger',
    'beaver': 'Beaver',
    'marten': 'Marten',
    'lion': 'Lion',
    'elephant': 'Elephant',
    'giraffe': 'Giraffe',
    'zebra': 'Zebra',
    'hippo': 'Hippo',
    'rhino': 'Rhino',
    'cheetah': 'Cheetah',
    'leopard': 'Leopard',
    'gorilla': 'Gorilla',
    'hyena': 'Hyena',
    'ostrich': 'Ostrich',
    'meerkat': 'Meerkat',
    'warthog': 'Warthog',
    'buffalo': 'Buffalo',
    'gazelle': 'Gazelle',
    'eagle': 'Eagle',
    'owl': 'Owl',
    'flamingo': 'Flamingo',
    'peacock': 'Peacock',
    'hummingbird': 'Hummingbird',
    'toucan': 'Toucan',
    'pelican': 'Pelican',
    'swan': 'Swan',
    'crow': 'Crow',
    'seagull': 'Seagull',
    'woodpecker': 'Woodpecker',
    'stork': 'Stork',
    'sparrow': 'Sparrow',
    'pigeon': 'Pigeon',
    'macaw': 'Macaw',
    'whale': 'Whale',
    'dolphin': 'Dolphin',
    'shark': 'Shark',
    'octopus': 'Octopus',
    'jellyfish': 'Jellyfish',
    'seahorse': 'Seahorse',
    'starfish': 'Starfish',
    'clownfish': 'Clownfish',
    'sea_turtle': 'Sea turtle',
    'crab': 'Crab',
    'lobster': 'Lobster',
    'stingray': 'Stingray',
    'squid': 'Squid',
    'orca': 'Orca',
    'angelfish': 'Angelfish',
    'butterfly': 'Butterfly',
    'ladybug': 'Ladybug',
    'ant': 'Ant',
    'dragonfly': 'Dragonfly',
    'caterpillar': 'Caterpillar',
    'snail': 'Snail',
    'spider': 'Spider',
    'grasshopper': 'Grasshopper',
    'beetle': 'Beetle',
    'firefly': 'Firefly',
    'moth': 'Moth',
    'cricket': 'Cricket',
    'praying_mantis': 'Praying mantis',
    'earthworm': 'Earthworm',
    'honeybee': 'Honeybee',
    'polar_bear': 'Polar bear',
    'penguin': 'Penguin',
    'walrus': 'Walrus',
    'seal': 'Seal',
    'arctic_fox': 'Arctic fox',
    'reindeer': 'Reindeer',
    'snowy_owl': 'Snowy owl',
    'musk_ox': 'Musk ox',
    'beluga': 'Beluga',
    'narwhal': 'Narwhal',
    'puffin': 'Puffin',
    'husky': 'Husky',
    'lemming': 'Lemming',
    'arctic_hare': 'Arctic hare',
    'sea_lion': 'Sea lion',
    'frog': 'Frog',
    'toad': 'Toad',
    'tree_frog': 'Tree frog',
    'snake': 'Snake',
    'lizard': 'Lizard',
    'chameleon': 'Chameleon',
    'gecko': 'Gecko',
    'crocodile': 'Crocodile',
    'alligator': 'Alligator',
    'tortoise': 'Tortoise',
    'salamander': 'Salamander',
    'iguana': 'Iguana',
    'komodo': 'Komodo dragon',
    'anole': 'Anole',
    'softshell_turtle': 'Softshell turtle',
  };

  static const _productsTr = {
    'cow': 'İnek',
    'horse': 'At',
    'sheep': 'Koyun',
    'goat': 'Keçi',
    'pig': 'Domuz',
    'chicken': 'Tavuk',
    'rooster': 'Horoz',
    'duck': 'Ördek',
    'turkey': 'Hindi',
    'donkey': 'Eşek',
    'rabbit': 'Tavşan',
    'goose': 'Kaz',
    'bee': 'Arı',
    'ox': 'Öküz',
    'llama': 'Lama',
    'cat': 'Kedi',
    'dog': 'Köpek',
    'hamster': 'Hamster',
    'budgie': 'Muhabbet kuşu',
    'parrot': 'Papağan',
    'guinea_pig': 'Gine domuzu',
    'goldfish': 'Japon balığı',
    'turtle': 'Kaplumbağa',
    'canary': 'Kanarya',
    'tropical_fish': 'Tropikal balık',
    'chinchilla': 'Şinşilla',
    'ferret': 'Gelincik',
    'kitten': 'Yavru kedi',
    'puppy': 'Yavru köpek',
    'corn_snake': 'Mısır yılanı',
    'bear': 'Ayı',
    'fox': 'Tilki',
    'wolf': 'Kurt',
    'deer': 'Geyik',
    'squirrel': 'Sincap',
    'hedgehog': 'Kirpi',
    'raccoon': 'Rakun',
    'moose': 'Moose',
    'wild_boar': 'Yaban domuzu',
    'lynx': 'Vaşak',
    'chipmunk': 'Sincap türü',
    'porcupine': 'Kirpi kuş',
    'badger': 'Porsuk',
    'beaver': 'Kunduz',
    'marten': 'Sansar',
    'lion': 'Aslan',
    'elephant': 'Fil',
    'giraffe': 'Zürafa',
    'zebra': 'Zebra',
    'hippo': 'Su aygırı',
    'rhino': 'Gergedan',
    'cheetah': 'Çita',
    'leopard': 'Leopar',
    'gorilla': 'Goril',
    'hyena': 'Sırtlan',
    'ostrich': 'Devekuşu',
    'meerkat': 'Surikat',
    'warthog': 'Yaban domuzcuk',
    'buffalo': 'Manda',
    'gazelle': 'Ceylan',
    'eagle': 'Kartal',
    'owl': 'Baykuş',
    'flamingo': 'Flamingo',
    'peacock': 'Tavus kuşu',
    'hummingbird': 'Sinekkuşu',
    'toucan': 'Tukan',
    'pelican': 'Pelikan',
    'swan': 'Kuğu',
    'crow': 'Karga',
    'seagull': 'Martı',
    'woodpecker': 'Ağaçkakan',
    'stork': 'Leylek',
    'sparrow': 'Serçe',
    'pigeon': 'Güvercin',
    'macaw': 'Papağan (macaw)',
    'whale': 'Balina',
    'dolphin': 'Yunus',
    'shark': 'Köpekbalığı',
    'octopus': 'Ahtapot',
    'jellyfish': 'Denizanası',
    'seahorse': 'Denizatı',
    'starfish': 'Denizyıldızı',
    'clownfish': 'Palyaço balığı',
    'sea_turtle': 'Deniz kaplumbağası',
    'crab': 'Yengeç',
    'lobster': 'Istakoz',
    'stingray': 'Vatoz',
    'squid': 'Kalamar',
    'orca': 'Orka',
    'angelfish': 'Melek balığı',
    'butterfly': 'Kelebek',
    'ladybug': 'Uğur böceği',
    'ant': 'Karınca',
    'dragonfly': 'Yusufçuk',
    'caterpillar': 'Tırtıl',
    'snail': 'Salyangoz',
    'spider': 'Örümcek',
    'grasshopper': 'Çekirge',
    'beetle': 'Böcek',
    'firefly': 'Ateşböceği',
    'moth': 'Güve',
    'cricket': 'Cırcır böceği',
    'praying_mantis': 'Dua eden böcek',
    'earthworm': 'Solucan',
    'honeybee': 'Bal arısı',
    'polar_bear': 'Kutup ayısı',
    'penguin': 'Penguen',
    'walrus': 'Mors',
    'seal': 'Fok',
    'arctic_fox': 'Kutup tilkisi',
    'reindeer': 'Ren geyiği',
    'snowy_owl': 'Kar baykuşu',
    'musk_ox': 'Misk öküzü',
    'beluga': 'Beluga',
    'narwhal': 'Narval',
    'puffin': 'Deniz papağanı',
    'husky': 'Husky',
    'lemming': 'Lemming',
    'arctic_hare': 'Kutup tavşanı',
    'sea_lion': 'Deniz aslanı',
    'frog': 'Kurbağa',
    'toad': 'Kara kurbağası',
    'tree_frog': 'Ağaç kurbağası',
    'snake': 'Yılan',
    'lizard': 'Kertenkele',
    'chameleon': 'Bukalemun',
    'gecko': 'Geko',
    'crocodile': 'Timsah',
    'alligator': 'Aligator',
    'tortoise': 'Kaplumbağa (kara)',
    'salamander': 'Semender',
    'iguana': 'İguana',
    'komodo': 'Komodo ejderi',
    'anole': 'Anole kertenkele',
    'softshell_turtle': 'Yumuşak kabuklu kaplumbağa',
  };

  static const _products = _productsEn;
}
