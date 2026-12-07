import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_tts/flutter_tts.dart';

/// Whether the device can actually read a language out loud.
enum VoiceAvailability {
  /// A matching voice is installed and will be used.
  ready,

  /// No matching voice was found. The engine is still asked to speak, but the
  /// parent should be told to install the language pack.
  missing,

  /// The platform did not tell us what it has, so we simply try.
  unknown,
}

/// The voice chosen for one language, and how it should be driven.
@immutable
class VoiceProfile {
  const VoiceProfile({
    required this.language,
    required this.rate,
    required this.pitch,
    this.voiceName,
    this.voiceId,
    this.lifelike = false,
  });

  /// Language tag spelled the way the engine spells it.
  final String language;

  /// Exact voice to use, or null when we could only narrow it to a language.
  final String? voiceName;

  /// Apple's stable identifier for the voice. It ships several voices under one
  /// name at different qualities, and only the identifier tells them apart.
  final String? voiceId;

  /// True when a neural or otherwise high fidelity voice was found. Those need
  /// no help sounding friendly, so they are left unshifted.
  final bool lifelike;

  final double rate;
  final double pitch;

  /// A voice was actually matched, rather than the language merely being asked
  /// for and hoped for.
  bool get isResolved => voiceName != null;
}

/// The engine voice that belongs to a language, found by inspecting the
/// catalogue rather than hoping `setLanguage` does the right thing.
@immutable
class VoiceHit {
  const VoiceHit({
    required this.language,
    this.name,
    this.id,
    this.lifelike = false,
  });

  final String language;
  final String? name;
  final String? id;
  final bool lifelike;
}

/// Whether a voice reads in a recognisably female or male timbre.
enum VoiceGender { female, male, unknown }

/// One installed voice a parent may pick for a language, ranked best first.
@immutable
class VoiceOption {
  const VoiceOption({
    required this.name,
    required this.locale,
    required this.score,
    this.id,
    this.lifelike = false,
    this.gender = VoiceGender.unknown,
  });

  final String name;
  final String locale;
  final String? id;
  final bool lifelike;
  final VoiceGender gender;

  /// Higher is more natural; only meaningful relative to other options.
  final int score;

  /// A short, readable label. Engines name voices like `tr-tr-x-mfm-network`
  /// or `com.apple.voice.premium.tr-TR.Yelda`, which no parent should have to
  /// parse.
  String get label => VoiceCatalog.prettyName(name, id: id);
}

/// How fast and how high each language is read, per platform.
///
/// Speech engines take a rate on a scale of their own: on iOS and Android the
/// plugin's normal pace is around 0.5, on the web and desktop it is 1. On top
/// of that every language packs a different number of syllables into a second,
/// so Hindi or Mandarin read at "normal" sound rushed to a three year old while
/// English sounds fine. These tables put the same unhurried, story-time pace
/// under every language.
abstract final class VoiceTuning {
  /// Share of the platform's normal pace, per language.
  static const pace = <String, double>{
    'en': 0.88,
    'tr': 0.84,
    'es': 0.84,
    'fr': 0.86,
    'pt': 0.86,
    'ru': 0.83,
    'hi': 0.80,
    'ar': 0.80,
    'bn': 0.80,
    'ur': 0.80,
    'zh': 0.82,
  };

  /// A little extra warmth for plain concatenative voices, which otherwise
  /// read flat. Neural voices already carry their own intonation and go
  /// uncannily wrong when shifted, so they never get this.
  static const warmth = <String, double>{
    'en': 1.02,
    'tr': 1.02,
    'es': 1.02,
    'fr': 1.01,
    'pt': 1.02,
    'ru': 1.01,
    'hi': 1.02,
    'ar': 1.0,
    'bn': 1.03,
    'ur': 1.0,
    'zh': 1.0,
  };

  /// Older voices slur when hurried; slowing them a touch more than the neural
  /// ones is what makes the consonants land.
  static const plainVoiceSlowdown = 0.88;

  /// Neural voices already sound human at engine default; a hair slower reads
  /// clearer to young listeners without sounding dragged.
  static const lifelikeTempo = 0.92;

  static double normalRate({
    required TargetPlatform platform,
    required bool web,
  }) {
    if (web) {
      return 1;
    }
    return switch (platform) {
      TargetPlatform.iOS || TargetPlatform.macOS => 0.48,
      TargetPlatform.android => 0.48,
      _ => 0.92,
    };
  }

  static double rate({
    required String base,
    required TargetPlatform platform,
    required bool web,
    required bool lifelike,
  }) {
    final normal = normalRate(platform: platform, web: web);
    final tempo = pace[base] ?? 0.86;
    return normal *
        tempo *
        (lifelike ? lifelikeTempo : plainVoiceSlowdown);
  }

  static double pitch({required String base, required bool lifelike}) {
    if (lifelike) {
      return 1;
    }
    return warmth[base] ?? 1.02;
  }
}

/// Shapes text before it reaches the engine.
///
/// An engine reads what it is given. Without a full stop it clips the last
/// word; given two sentences it rushes across the gap; given an emoji it may
/// spell out its Unicode name. Small edits here are worth more than any voice
/// setting.
abstract final class VoicePhrasing {
  static const _terminal = '.!?。！？।۔؟…';

  static final _emoji = RegExp(
    r'[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}\u{FE0F}\u{200D}]',
    unicode: true,
  );

  static final _whitespace = RegExp(r'\s+');

  /// Sentence boundaries in every supported script. Ellipses are left alone
  /// because they mark a pause inside a thought, not the end of one.
  static final _boundary = RegExp(r'(?<=[.!?。！？।۔؟])\s+');

  /// The full stop a language actually uses. Some engines read a Latin period
  /// after Devanagari or Urdu text as a pause with no falling tone.
  static String stopFor(String localeCode) {
    return switch (VoiceCatalog.baseOf(localeCode)) {
      'zh' => '。',
      'hi' || 'bn' => '।',
      'ur' => '۔',
      _ => '.',
    };
  }

  /// Cleans one utterance and gives it an ending.
  static String prepare(String text, String localeCode) {
    var cleaned = text
        .replaceAll(_emoji, ' ')
        .replaceAll(_whitespace, ' ')
        .trim();
    if (cleaned.isEmpty) {
      return '';
    }
    final last = cleaned[cleaned.length - 1];
    if (!_terminal.contains(last)) {
      cleaned = '$cleaned${stopFor(localeCode)}';
    }
    return cleaned;
  }

  /// Splits a passage into sentences the engine can take one breath between.
  static List<String> sentences(String text, String localeCode) {
    final prepared = prepare(text, localeCode);
    if (prepared.isEmpty) {
      return const [];
    }
    final out = <String>[];
    for (final part in prepared.split(_boundary)) {
      final trimmed = part.trim();
      if (trimmed.isEmpty) {
        continue;
      }
      out.addAll(_clauses(trimmed, localeCode));
    }
    return out;
  }

  /// The pause between two sentences, a real beat rather than the clipped
  /// full stop an engine puts there on its own.
  static Duration beat(String localeCode) {
    return switch (VoiceCatalog.baseOf(localeCode)) {
      'zh' || 'hi' || 'bn' || 'ur' || 'ar' => const Duration(milliseconds: 410),
      _ => const Duration(milliseconds: 340),
    };
  }

  static final _clause = RegExp(r',\s+');

  /// Long facts breathe better when the engine takes them clause by clause.
  static List<String> _clauses(String sentence, String localeCode) {
    if (sentence.length < 38 || !sentence.contains(',')) {
      return [sentence];
    }
    return [
      for (final chunk in sentence.split(_clause))
        if (chunk.trim().isNotEmpty) prepare(chunk.trim(), localeCode),
    ];
  }
}

/// Picks a native voice out of whatever the device reported.
///
/// Kept free of FlutterTts so the ranking can be tested with a fake catalogue:
/// the whole accent bug is "we asked for Turkish and the engine kept English".
abstract final class VoiceCatalog {
  static const candidates = <String, List<String>>{
    'en': ['en-US', 'en-GB', 'en-AU', 'en-IE', 'en-ZA', 'en-IN', 'en'],
    'tr': ['tr-TR', 'tr'],
    'es': ['es-ES', 'es-MX', 'es-US', 'es-AR', 'es-CO', 'es'],
    'fr': ['fr-FR', 'fr-CA', 'fr-BE', 'fr-CH', 'fr'],
    'pt': ['pt-BR', 'pt-PT', 'pt'],
    'ru': ['ru-RU', 'ru'],
    'hi': ['hi-IN', 'hi'],
    'ar': ['ar-SA', 'ar-EG', 'ar-AE', 'ar-JO', 'ar-MA', 'ar-001', 'ar'],
    'bn': ['bn-BD', 'bn-IN', 'bn'],
    'ur': ['ur-PK', 'ur-IN', 'ur'],
    'zh': [
      'zh-CN',
      'zh-Hans-CN',
      'cmn-Hans-CN',
      'zh-Hans',
      'zh',
      'zh-TW',
      'zh-HK',
    ],
  };

  static const aliases = <String, List<String>>{
    'zh': ['cmn'],
  };

  static const languageWords = <String, List<String>>{
    'en': ['english', 'en-us', 'en-gb', 'en_us', 'en_gb'],
    'tr': ['turkish', 'türk', 'turkce', 'türkçe', 'tr-tr', 'tr_tr'],
    'es': ['spanish', 'español', 'espanol', 'castilian', 'es-es', 'es-mx'],
    'fr': ['french', 'français', 'francais', 'fr-fr', 'fr_fr'],
    'pt': ['portuguese', 'português', 'portugues', 'pt-br', 'pt-pt'],
    'ru': ['russian', 'русский', 'ru-ru', 'ru_ru'],
    'hi': ['hindi', 'हिन्दी', 'hi-in', 'hi_in'],
    'ar': ['arabic', 'العربية', 'ar-sa', 'ar-eg', 'ar_sa'],
    'bn': ['bengali', 'bangla', 'বাংলা', 'bn-bd', 'bn-in'],
    'ur': ['urdu', 'اردو', 'ur-pk', 'ur-in'],
    'zh': ['chinese', 'mandarin', 'cantonese', '中文', 'zh-cn', 'zh-tw', 'cmn'],
  };

  /// Voices the platforms ship for each language, best first. Apple names
  /// theirs; Google's Android voices are only distinguishable by the code in
  /// the middle of the id (`tr-tr-x-mfm-network`), listed here as well.
  static const nativeNames = <String, List<String>>{
    'en': [
      'samantha',
      'siri',
      'karen',
      'moira',
      'nicky',
      'aria',
      'zira',
      'hazel',
      'ava',
      'allison',
      'zoe',
    ],
    'tr': ['yelda', 'emel', 'tolga', 'x-mfm', 'x-trf'],
    'es': [
      'monica',
      'mónica',
      'jorge',
      'paulina',
      'conchita',
      'enrique',
      'penelope',
      'marisol',
    ],
    'fr': [
      'thomas',
      'amelie',
      'amélie',
      'celine',
      'céline',
      'audrey',
      'marie',
      'hortense',
      'aurelie',
      'aurélie',
    ],
    'pt': ['luciana', 'fernanda', 'joana', 'daniel', 'catarina'],
    'ru': ['milena', 'irina', 'yuri', 'katya'],
    'hi': ['lekha', 'hemant', 'kavya', 'neel'],
    'ar': ['maged', 'laila', 'tarik', 'majed', 'mariam'],
    'bn': ['piya', 'bashkar'],
    'ur': ['asaf', 'salma'],
    'zh': [
      'tingting',
      'ting-ting',
      'sin-ji',
      'meijia',
      'mei-jia',
      'lili',
      'shanshan',
      'yu-shu',
    ],
  };

  static const lifelikeMarks = [
    'neural',
    'natural',
    'premium',
    'enhanced',
    'wavenet',
    'studio',
    'journey',
    'siri',
    'multilingual',
    'polyglot',
  ];

  /// Apple only reveals a voice's grade through its identifier.
  static const lifelikeIds = [
    'com.apple.voice.premium',
    'com.apple.voice.enhanced',
    'com.apple.ttsbundle.siri',
    'com.apple.speech.voice.siri',
  ];

  static const decentMarks = ['google', 'online', 'server', 'network'];

  static const _femaleMarks = [
    'female',
    'woman',
    'yelda',
    'emel',
    'monica',
    'mónica',
    'paulina',
    'conchita',
    'penelope',
    'marisol',
    'amelie',
    'amélie',
    'celine',
    'céline',
    'audrey',
    'marie',
    'hortense',
    'aurelie',
    'aurélie',
    'luciana',
    'fernanda',
    'joana',
    'catarina',
    'milena',
    'irina',
    'katya',
    'laila',
    'mariam',
    'piya',
    'salma',
    'lekha',
    'kavya',
    'samantha',
    'karen',
    'moira',
    'nicky',
    'aria',
    'zira',
    'hazel',
    'ava',
    'allison',
    'zoe',
    'tingting',
    'ting-ting',
    'sin-ji',
    'meijia',
    'mei-jia',
    'lili',
    'shanshan',
    'yu-shu',
  ];

  static const _maleMarks = [
    'male',
    'man',
    'tolga',
    'jorge',
    'enrique',
    'thomas',
    'daniel',
    'yuri',
    'hemant',
    'neel',
    'maged',
    'tarik',
    'majed',
    'asaf',
    'bashkar',
  ];

  static const _androidFemaleCodes = {
    'trf',
    'vlf',
    'sfg',
    'tpf',
    'iob',
    'afb',
    'fem',
    'wfb',
  };

  static const _androidMaleCodes = {
    'mfm',
    'iom',
    'msm',
    'wmd',
    'tmc',
    'mal',
  };

  static const poorMarks = [
    'compact',
    'espeak',
    'e-speak',
    'eloquence',
    'pico',
    'novelty',
    'albert',
    'bad news',
    'good news',
    'bahh',
    'bells',
    'boing',
    'bubbles',
    'cellos',
    'deranged',
    'hysterical',
    'jester',
    'organ',
    'superstar',
    'trinoids',
    'whisper',
    'wobble',
    'zarvox',
  ];

  static const _fineQualities = {'premium', 'enhanced', 'very high'};

  /// Ranks one voice for a language, or returns null when it does not speak it.
  static int? score(Map<String, String> voice, String base) {
    final name = voice['name'] ?? '';
    if (name.isEmpty) {
      return null;
    }
    final locale = localeOf(voice);
    if (!belongs(base, locale: locale, name: name)) {
      return null;
    }
    final ranking = candidatesFor(base);
    final id = voice['identifier'] ?? '';

    var score = 1000;
    final rank = ranking.indexWhere((tag) => normalise(tag) == locale);
    score += rank >= 0 ? (ranking.length - rank) * 40 : 0;
    if (hasMark(name, languageWords[base] ?? const [])) {
      score += 180;
    }
    if (hasMark(name, nativeNames[base] ?? const [])) {
      score += 220;
    }
    if (isLifelike(voice)) {
      score += 480;
    } else if (hasMark(name, decentMarks)) {
      score += 190;
    }
    if (hasMark(name, poorMarks) || id.contains('compact')) {
      score -= 900;
    }
    score += switch (voice['quality']) {
      'premium' => 380,
      'very high' => 300,
      'enhanced' || 'high' => 200,
      'low' => -150,
      'very low' => -300,
      _ => 0,
    };
    final lowerName = name.toLowerCase();
    if (isAndroidNetworkName(lowerName)) {
      score += 340;
    } else if (isAndroidLocalName(lowerName)) {
      score -= 380;
    }
    if (id.contains('com.apple.voice.compact')) {
      score -= 420;
    }
    // Cloud voices on Google TTS are usually far more natural than `-local`.
    if (voice['network_required'] == '1') {
      score += 120;
    }
    if (hasMark(name, const ['female', 'woman']) ||
        voice['gender'] == 'female') {
      score += 60;
    }
    return score;
  }

  static bool isAndroidNetworkName(String lowerName) {
    return RegExp(
      r'^[a-z]{2,3}-[a-z]{2,3}-x-[a-z0-9]+-network$',
    ).hasMatch(lowerName);
  }

  static bool isAndroidLocalName(String lowerName) {
    return RegExp(
      r'^[a-z]{2,3}-[a-z]{2,3}-x-[a-z0-9]+-local$',
    ).hasMatch(lowerName);
  }

  static bool isLifelike(Map<String, String> voice) {
    final name = voice['name'] ?? '';
    final lowerName = name.toLowerCase();
    final id = (voice['identifier'] ?? '').toLowerCase();
    return hasMark(name, lifelikeMarks) ||
        lifelikeIds.any(id.contains) ||
        _fineQualities.contains(voice['quality']) ||
        isAndroidNetworkName(lowerName);
  }

  static VoiceHit pick({
    required String localeCode,
    List<Map<String, String>> voices = const [],
    List<String> installed = const [],
    String? preferredName,
  }) {
    final base = baseOf(localeCode);
    final ranking = candidatesFor(base);
    Map<String, String>? best;
    var bestScore = -99999;

    for (final voice in voices) {
      final score = VoiceCatalog.score(voice, base);
      if (score == null) {
        continue;
      }
      // A parent's explicit choice beats every heuristic, as long as the voice
      // really speaks the language; a stale preference for a deleted voice
      // simply falls through to the ranking.
      if (preferredName != null && voice['name'] == preferredName) {
        best = voice;
        bestScore = 1 << 30;
        break;
      }
      if (best == null || score > bestScore) {
        best = voice;
        bestScore = score;
      }
    }

    final language =
        best?['locale'] ??
        best?['language'] ??
        matchInstalled(base, installed) ??
        ranking.first;
    final name = best?['name'];
    final identifier = best?['identifier'];
    return VoiceHit(
      language: language,
      name: name != null && name.isNotEmpty ? name : null,
      id: identifier != null && identifier.isNotEmpty ? identifier : null,
      lifelike: best != null && isLifelike(best),
    );
  }

  /// Best natural female and male voices for a language — at most two choices.
  static List<VoiceOption> options({
    required String localeCode,
    required List<Map<String, String>> voices,
  }) {
    final base = baseOf(localeCode);
    final seen = <String>{};
    final found = <VoiceOption>[];
    for (final voice in voices) {
      final score = VoiceCatalog.score(voice, base);
      final name = voice['name'] ?? '';
      if (score == null || !seen.add(name)) {
        continue;
      }
      final id = voice['identifier'];
      found.add(
        VoiceOption(
          name: name,
          locale: voice['locale'] ?? voice['language'] ?? '',
          id: id != null && id.isNotEmpty ? id : null,
          lifelike: isLifelike(voice),
          score: score,
          gender: genderOf(voice),
        ),
      );
    }
    found.sort((a, b) => b.score.compareTo(a.score));
    return _parentVoiceChoices(found);
  }

  static VoiceGender genderOf(Map<String, String> voice) {
    final raw = voice['gender']?.toLowerCase();
    if (raw == 'female') {
      return VoiceGender.female;
    }
    if (raw == 'male') {
      return VoiceGender.male;
    }
    final name = voice['name'] ?? '';
    final id = voice['identifier'] ?? '';
    final blob = '$name $id'.toLowerCase();
    final android = RegExp(
      r'^[a-z]{2,3}-[a-z]{2,3}-x-([a-z0-9]+)-(local|network)$',
      caseSensitive: false,
    ).firstMatch(name);
    if (android != null) {
      final code = android.group(1)!.toLowerCase();
      if (_androidFemaleCodes.contains(code)) {
        return VoiceGender.female;
      }
      if (_androidMaleCodes.contains(code)) {
        return VoiceGender.male;
      }
    }
    if (hasMark(blob, _femaleMarks)) {
      return VoiceGender.female;
    }
    if (hasMark(blob, _maleMarks)) {
      return VoiceGender.male;
    }
    return VoiceGender.unknown;
  }

  static List<VoiceOption> _parentVoiceChoices(List<VoiceOption> ranked) {
    VoiceOption? female;
    VoiceOption? male;
    for (final option in ranked) {
      switch (option.gender) {
        case VoiceGender.female:
          female ??= option;
        case VoiceGender.male:
          male ??= option;
        case VoiceGender.unknown:
          break;
      }
    }
    final out = <VoiceOption>[];
    if (female != null) {
      out.add(female);
    }
    if (male != null) {
      out.add(male);
    }
    if (out.isEmpty && ranked.isNotEmpty) {
      out.add(ranked.first);
    }
    return out;
  }

  /// Turns `tr-tr-x-mfm-network` or `com.apple.voice.premium.tr-TR.Yelda`
  /// into something a parent can read off a list.
  static String prettyName(String name, {String? id}) {
    // Apple: the last dotted segment is the given name.
    final appleId = id ?? '';
    if (appleId.startsWith('com.apple.')) {
      final given = appleId.split('.').last;
      if (given.isNotEmpty && !RegExp(r'^[a-z]{2}-[A-Z]{2}$').hasMatch(given)) {
        final grade = appleId.contains('premium')
            ? ' (Premium)'
            : appleId.contains('enhanced')
            ? ' (Enhanced)'
            : '';
        return '$given$grade';
      }
    }
    // Android: xx-xx-x-code-local|network.
    final android = RegExp(
      r'^([a-z]{2,3})-([a-z]{2,3})-x-([a-z0-9]+)-(local|network)$',
      caseSensitive: false,
    ).firstMatch(name);
    if (android != null) {
      final code = android.group(3)!.toUpperCase();
      final where = android.group(4)!.toLowerCase() == 'network'
          ? 'online'
          : 'offline';
      return 'Voice $code ($where)';
    }
    return name;
  }

  static bool belongs(
    String base, {
    required String locale,
    required String name,
  }) {
    if (speaks(locale, base)) {
      return true;
    }
    if (hasMark(name, languageWords[base] ?? const [])) {
      return true;
    }
    if (hasMark(name, nativeNames[base] ?? const [])) {
      return true;
    }
    final lower = name.toLowerCase();
    if (lower.startsWith('$base-') || lower.startsWith('${base}_')) {
      return true;
    }
    return false;
  }

  static String localeOf(Map<String, String> voice) {
    final raw = voice['locale'] ?? voice['language'] ?? '';
    if (raw.trim().isNotEmpty) {
      return normalise(raw);
    }
    final name = voice['name'] ?? '';
    final match = RegExp(
      r'([a-z]{2})[-_]([a-z]{2})',
      caseSensitive: false,
    ).firstMatch(name);
    if (match != null) {
      return normalise('${match.group(1)}-${match.group(2)}');
    }
    return '';
  }

  static String? matchInstalled(String base, List<String> installed) {
    if (installed.isEmpty) {
      return null;
    }
    for (final candidate in candidatesFor(base)) {
      final wanted = normalise(candidate);
      for (final tag in installed) {
        if (normalise(tag) == wanted) {
          return tag;
        }
      }
    }
    for (final tag in installed) {
      if (speaks(normalise(tag), base)) {
        return tag;
      }
    }
    return null;
  }

  static bool speaks(String locale, String base) {
    for (final subtag in [base, ...?aliases[base]]) {
      if (locale == subtag || locale.startsWith('$subtag-')) {
        return true;
      }
    }
    return false;
  }

  static bool hasMark(String name, List<String> marks) {
    final lower = name.toLowerCase();
    return marks.any(lower.contains);
  }

  static List<String> candidatesFor(String localeCode) {
    return candidates[baseOf(localeCode)] ?? candidates['en']!;
  }

  static String baseOf(String localeCode) {
    return normalise(localeCode).split('-').first;
  }

  static String normalise(String tag) {
    return tag.trim().replaceAll('_', '-').toLowerCase();
  }
}

/// Speaks words and short facts in the language the child is learning.
///
/// Getting this right is mostly about refusing the engine's own first guess.
/// Asked only for a language, a device happily reads Turkish with whatever
/// voice happens to be loaded, which is usually the English one, so every
/// language ends up with an English accent. The fix is to enumerate the
/// installed voices, pick the best one that genuinely belongs to the language,
/// and pin it before every utterance — engines forget between calls.
class VoiceHub {
  VoiceHub._();

  static final VoiceHub instance = VoiceHub._();

  FlutterTts? _tts;
  Future<FlutterTts?>? _bootstrapping;
  Future<void>? _warmUpChain;
  List<String>? _installed;
  List<Map<String, String>>? _voices;
  final _profiles = <String, VoiceProfile>{};
  var _preferred = <String, String>{};
  var _utterance = 0;

  bool get _inTest {
    return WidgetsBinding.instance.runtimeType.toString().contains('Test');
  }

  /// The parent's chosen voice per language, from settings. Clears cached
  /// profiles so the next utterance picks the new voice up.
  void setPreferredVoices(Map<String, String> preferred) {
    if (mapEquals(preferred, _preferred)) {
      return;
    }
    _preferred = Map.of(preferred);
    _profiles.clear();
  }

  /// Clears cached voice lists and picks again. Use when the engine may have
  /// woken up after launch or the parent just installed a better speech pack.
  Future<void> refreshCatalogue({bool force = false}) async {
    if (_inTest) {
      return;
    }
    if (force) {
      _voices = null;
      _installed = null;
      _profiles.clear();
    }
    try {
      final tts = await _ensure();
      if (tts == null) {
        return;
      }
      await _refreshCatalogue(tts, force: force);
    } catch (_) {}
  }

  /// True when the voice pinned for [localeCode] is neural, premium, or online.
  Future<bool> usesLifelikeVoice(String localeCode) async {
    if (_inTest) {
      return false;
    }
    try {
      if (await _ensure() == null) {
        return false;
      }
      return (await _profileFor(localeCode)).lifelike;
    } catch (_) {
      return false;
    }
  }

  /// Loads the engine and resolves the voice for [localeCode] ahead of time,
  /// so the first word a child taps is not also the first time the engine
  /// wakes up.
  Future<void> warmUp(String localeCode) async {
    if (_inTest) {
      return;
    }
    final previous = _warmUpChain;
    final job = () async {
      if (previous != null) {
        await previous;
      }
      await _warmUpImpl(localeCode);
    }();
    _warmUpChain = job;
    try {
      await job;
    } catch (_) {}
  }

  Future<void> _warmUpImpl(String localeCode) async {
    final tts = await _ensure();
    if (tts == null) {
      return;
    }
    await _refreshCatalogue(tts, force: false);
    var profile = await _profileFor(localeCode);
    if (!profile.isResolved) {
      await _refreshCatalogue(tts, force: true);
      _profiles.clear();
      profile = await _profileFor(localeCode);
    }
    await _pin(tts, profile);
  }

  Future<void> speak(
    String text, {
    required String localeCode,
    required bool enabled,
  }) async {
    if (!enabled || _inTest) {
      return;
    }
    final sentences = VoicePhrasing.sentences(text, localeCode);
    if (sentences.isEmpty) {
      return;
    }
    try {
      final tts = await _ensure();
      if (tts == null) {
        return;
      }
      var profile = await _profileFor(localeCode);
      if (!profile.isResolved) {
        await _refreshCatalogue(tts, force: true);
        _profiles.clear();
        profile = await _profileFor(localeCode);
      }
      await tts.stop();
      final ticket = ++_utterance;
      for (var i = 0; i < sentences.length; i++) {
        if (ticket != _utterance) {
          // Something newer was asked for; let it have the engine.
          return;
        }
        if (i > 0) {
          await Future<void>.delayed(VoicePhrasing.beat(localeCode));
        }
        // Engines drop a pinned voice after stop(), setLanguage(), or even
        // after a previous utterance. Re-applying on every speak is what keeps
        // Turkish from being read by Samantha.
        await _pin(tts, profile);
        await tts.speak(sentences[i]);
      }
    } catch (_) {}
  }

  /// Reads [text] with one specific installed voice, without changing the
  /// saved preference. This is the "try it" button in the parent's picker.
  Future<void> preview(
    String text, {
    required String localeCode,
    required VoiceOption voice,
  }) async {
    if (_inTest) {
      return;
    }
    final prepared = VoicePhrasing.prepare(text, localeCode);
    if (prepared.isEmpty) {
      return;
    }
    try {
      final tts = await _ensure();
      if (tts == null) {
        return;
      }
      final base = VoiceCatalog.baseOf(localeCode);
      final profile = VoiceProfile(
        language: voice.locale.isEmpty
            ? VoiceCatalog.candidatesFor(base).first
            : voice.locale,
        voiceName: voice.name,
        voiceId: voice.id,
        lifelike: voice.lifelike,
        rate: VoiceTuning.rate(
          base: base,
          platform: defaultTargetPlatform,
          web: kIsWeb,
          lifelike: voice.lifelike,
        ),
        pitch: VoiceTuning.pitch(base: base, lifelike: voice.lifelike),
      );
      await tts.stop();
      ++_utterance;
      await _pin(tts, profile);
      await tts.speak(prepared);
    } catch (_) {}
  }

  Future<void> stop() async {
    ++_utterance;
    try {
      await _tts?.stop();
    } catch (_) {}
  }

  Future<VoiceAvailability> availability(String localeCode) async {
    if (_inTest) {
      return VoiceAvailability.unknown;
    }
    try {
      if (await _ensure() == null) {
        return VoiceAvailability.unknown;
      }
      if (_installed == null && _voices == null) {
        return VoiceAvailability.unknown;
      }
      final profile = await _profileFor(localeCode);
      return profile.isResolved ||
              VoiceCatalog.matchInstalled(
                    VoiceCatalog.baseOf(localeCode),
                    _installed ?? const [],
                  ) !=
                  null
          ? VoiceAvailability.ready
          : VoiceAvailability.missing;
    } catch (_) {
      return VoiceAvailability.unknown;
    }
  }

  Future<String?> voiceName(String localeCode) async {
    if (_inTest) {
      return null;
    }
    try {
      if (await _ensure() == null) {
        return null;
      }
      final profile = await _profileFor(localeCode);
      final name = profile.voiceName;
      return name == null
          ? null
          : VoiceCatalog.prettyName(name, id: profile.voiceId);
    } catch (_) {
      return null;
    }
  }

  /// Installed voices that speak [localeCode], best first.
  Future<List<VoiceOption>> options(String localeCode) async {
    if (_inTest) {
      return const [];
    }
    try {
      if (await _ensure() == null) {
        return const [];
      }
      return VoiceCatalog.options(
        localeCode: localeCode,
        voices: _voices ?? const [],
      );
    } catch (_) {
      return const [];
    }
  }

  Future<FlutterTts?> _ensure() async {
    final existing = _tts;
    if (existing != null) {
      await _refreshCatalogue(existing);
      return existing;
    }

    _bootstrapping ??= _createEngine();
    try {
      return await _bootstrapping!;
    } catch (_) {
      return null;
    }
  }

  Future<FlutterTts?> _createEngine() async {
    try {
      final tts = FlutterTts();
      await tts.awaitSpeakCompletion(true);
      await _preferEngine(tts);

      if (defaultTargetPlatform == TargetPlatform.iOS && !kIsWeb) {
        await tts.setSharedInstance(true);
        await tts.setIosAudioCategory(IosTextToSpeechAudioCategory.playback, [
          IosTextToSpeechAudioCategoryOptions.mixWithOthers,
          IosTextToSpeechAudioCategoryOptions.duckOthers,
          IosTextToSpeechAudioCategoryOptions.defaultToSpeaker,
        ]);
      }

      _tts = tts;
      await _refreshCatalogue(tts, force: false);
      return tts;
    } catch (_) {
      _bootstrapping = null;
      _tts = null;
      rethrow;
    }
  }

  Future<void> _preferEngine(FlutterTts tts) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return;
    }
    try {
      final engines = await tts.getEngines;
      if (engines is! List) {
        return;
      }
      final names = [for (final entry in engines) entry.toString()];
      const wanted = [
        'com.google.android.tts',
        'com.google.android.googlequicksearchbox',
      ];
      for (final id in wanted) {
        if (names.any((name) => name.contains(id))) {
          await tts.setEngine(id);
          return;
        }
      }
      final google = names.where(
        (name) => name.toLowerCase().contains('google'),
      );
      if (google.isNotEmpty) {
        await tts.setEngine(google.first);
      }
    } catch (_) {}
  }

  Future<void> _refreshCatalogue(FlutterTts tts, {bool force = false}) async {
    if (!force &&
        ((_voices?.isNotEmpty ?? false) || (_installed?.isNotEmpty ?? false))) {
      return;
    }
    if (force) {
      _voices = null;
      _installed = null;
    }
    for (var attempt = 0; attempt < 8; attempt++) {
      await _readLanguages(tts);
      await _readVoices(tts);
      if ((_voices?.isNotEmpty ?? false) || (_installed?.isNotEmpty ?? false)) {
        return;
      }
      await Future<void>.delayed(const Duration(milliseconds: 120));
    }
  }

  Future<void> _readLanguages(FlutterTts tts) async {
    try {
      final languages = await tts.getLanguages;
      if (languages is! List) {
        return;
      }
      _installed = [
        for (final entry in languages)
          if (entry != null) entry.toString(),
      ];
    } catch (_) {}
  }

  Future<void> _readVoices(FlutterTts tts) async {
    try {
      final voices = await tts.getVoices;
      if (voices is! List) {
        return;
      }
      _voices = [
        for (final entry in voices)
          if (entry is Map)
            {
              for (final pair in entry.entries)
                pair.key.toString(): pair.value?.toString() ?? '',
            },
      ];
    } catch (_) {}
  }

  Future<VoiceProfile> _profileFor(String localeCode) async {
    final base = VoiceCatalog.baseOf(localeCode);
    final cached = _profiles[base];
    if (cached != null) {
      return cached;
    }

    final hit = VoiceCatalog.pick(
      localeCode: localeCode,
      voices: _voices ?? const [],
      installed: _installed ?? const [],
      preferredName: _preferred[base],
    );
    final profile = VoiceProfile(
      language: hit.language,
      voiceName: hit.name,
      voiceId: hit.id,
      lifelike: hit.lifelike,
      rate: VoiceTuning.rate(
        base: base,
        platform: defaultTargetPlatform,
        web: kIsWeb,
        lifelike: hit.lifelike,
      ),
      pitch: VoiceTuning.pitch(base: base, lifelike: hit.lifelike),
    );
    // An unresolved pick is usually "the voice list had not loaded yet".
    // Caching it would lock every later utterance onto the English fallback.
    if (profile.isResolved) {
      _profiles[base] = profile;
    }
    return profile;
  }

  Future<void> _pin(FlutterTts tts, VoiceProfile profile) async {
    final tags = <String>{
      profile.language,
      profile.language.replaceAll('-', '_'),
      profile.language.replaceAll('_', '-'),
    };
    for (final tag in tags) {
      try {
        await tts.setLanguage(tag);
        break;
      } catch (_) {}
    }

    final name = profile.voiceName;
    if (name == null) {
      await tts.setSpeechRate(profile.rate);
      await tts.setPitch(profile.pitch);
      await tts.setVolume(1);
      return;
    }

    var pinned = false;
    for (final locale in tags) {
      try {
        await tts.setVoice({
          'name': name,
          'locale': locale,
          if (profile.voiceId != null) 'identifier': profile.voiceId!,
        });
        pinned = true;
        break;
      } catch (_) {}
    }
    if (!pinned) {
      try {
        await tts.setVoice({'name': name, 'locale': profile.language});
      } catch (_) {}
    }

    await tts.setSpeechRate(profile.rate);
    await tts.setPitch(profile.pitch);
    await tts.setVolume(1);
  }
}
